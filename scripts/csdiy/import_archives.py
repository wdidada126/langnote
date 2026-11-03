"""Import official student distributions when no canonical GitHub starter exists.

These repositories are explicitly archives imported by us, not claimed GitHub forks.
"""
import concurrent.futures
import hashlib
import io
import json
from datetime import date
from pathlib import Path, PurePosixPath
import subprocess
import tarfile
import urllib.request
import zipfile
from catalog import ROOT

TASKS = [
    dict(course='CS231', name='cs231n-2026', language='py', version='Spring 2026 官方作业 ZIP 导入，非 GitHub fork',
         evidence='https://cs231n.stanford.edu/assignments.html',
         archives=[(f'assignment{i}', f'https://cs231n.github.io/assignments/2026/assignment{i}.zip') for i in range(1, 4)]),
    dict(course='CS224n', name='cs224n-w26', language='py', version='Winter 2026 官方 a1-a4 ZIP 导入，非 GitHub fork',
         evidence='https://web.stanford.edu/class/cs224n/',
         archives=[(f'a{i}', f'https://web.stanford.edu/class/cs224n/assignments_w26/a{i}.zip') for i in range(1, 5)]),
    dict(course='CSAPP', name='csapp-student-handouts', language='c', version='CSAPP 3e 官方公开 student handout；未冒充校内定制期次',
         evidence='https://csapp.cs.cmu.edu/3e/labs.html',
         archives=[(name, f'https://csapp.cs.cmu.edu/3e/{name}-handout.tar')
                   for name in ['datalab', 'archlab', 'cachelab', 'perflab', 'shlab', 'malloclab', 'proxylab']]),
]


def run(args, cwd=None):
    p = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if p.returncode:
        raise RuntimeError(p.stderr[-1400:])
    return p.stdout.strip()


def unpack(payload, target):
    if zipfile.is_zipfile(io.BytesIO(payload)):
        archive = zipfile.ZipFile(io.BytesIO(payload))
        records = [(i.filename, i.file_size, (i.external_attr >> 16) & 0o777,
                    lambda i=i: archive.read(i)) for i in archive.infolist() if not i.is_dir()]
    else:
        archive = tarfile.open(fileobj=io.BytesIO(payload), mode='r:*')
        if any(i.issym() or i.islnk() for i in archive.getmembers()):
            raise RuntimeError('Archive links require explicit inspection')
        records = [(i.name, i.size, i.mode, lambda i=i: archive.extractfile(i).read())
                   for i in archive.getmembers() if i.isfile()]
    records = [r for r in records if '__MACOSX' not in r[0] and not PurePosixPath(r[0]).name.startswith(('._', '.DS_Store'))]
    parts = [PurePosixPath(r[0].replace('\\', '/')).parts for r in records]
    if any(not p or p[0] == '/' or '..' in p or ':' in p[0] or '.git' in p for p in parts):
        raise RuntimeError('Unsafe archive member path')
    strip_root = len({p[0] for p in parts}) == 1 and all(len(p) > 1 for p in parts)
    if sum(r[1] for r in records) > 512 * 1024 * 1024:
        raise RuntimeError('Distribution exceeds inspection size budget')
    executable = []
    for record, path_parts in zip(records, parts):
        relative = Path(*(path_parts[1:] if strip_root else path_parts))
        path = target / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        contents = record[3]()
        if path.exists() and path.read_bytes() != contents:
            raise RuntimeError('Existing imported file differs; left unchanged: ' + str(path))
        path.write_bytes(contents)
        if record[2] & 0o111:
            executable.append(path)
    archive.close()
    return executable


def import_course(task):
    destination = Path('D:/develops/git/github') / task['language'] / task['name']
    result = dict(task)
    try:
        marker = destination / '.csdiy-import-state.json'
        if destination.exists():
            if not marker.exists() or (destination / '.git').exists():
                raise RuntimeError('Destination already exists without a resumable import marker; not overwritten')
            state = json.loads(marker.read_text(encoding='utf-8'))
            if state.get('name') != task['name']:
                raise RuntimeError('Import marker does not match task')
        else:
            destination.mkdir()
            marker.write_text(json.dumps(dict(name=task['name'], phase='importing')), encoding='utf-8')
        locks, executable = [], []
        for label, url in task['archives']:
            request = urllib.request.Request(url, headers={'User-Agent': 'CourseSourceImport/1.0'})
            with urllib.request.urlopen(request, timeout=90) as response:
                payload = response.read()
            locks.append(dict(directory=label, url=url, sha256=hashlib.sha256(payload).hexdigest(), bytes=len(payload)))
            executable += unpack(payload, destination / label)
            print(json.dumps({'event': 'archive-imported', 'course': task['course'], 'label': label, 'bytes': len(payload)}), flush=True)
        (destination / 'SOURCE.json').write_text(json.dumps(dict(publication_kind='official-archive-import', imported_at=date.today().isoformat(),
                                                               evidence=task['evidence'], archives=locks), indent=2) + '\n', encoding='utf-8')
        (destination / '.gitignore').write_text('.DS_Store\n._*\n__MACOSX/\n__pycache__/\n*.pyc\n.venv/\n**/target/\n.csdiy-import-state.json\n', encoding='utf-8')
        (destination / 'README-source.md').write_text('# Official student starter distributions\n\n' + task['version'] + '\n\nSource: ' + task['evidence'] +
                                                    '\n\nOriginal student starter code is stored under one directory per archive. SOURCE.json records exact downloads and SHA256 hashes. '
                                                    'This is an imported source mirror, not an upstream GitHub fork. Importing it is not lab completion.\n', encoding='utf-8')
        run(['git', 'init', '-b', 'main'], destination)
        run(['git', 'add', '.'], destination)
        for path in executable:
            relative = path.relative_to(destination).as_posix()
            tracked = subprocess.run(['git', 'ls-files', '--error-unmatch', relative], cwd=destination, capture_output=True)
            if tracked.returncode == 0:
                run(['git', 'update-index', '--chmod=+x', relative], destination)
        run(['git', 'commit', '-m', 'Import official student starter archives with source hashes'], destination)
        run(['gh', 'repo', 'create', 'edidada/' + task['name'], '--public', '--description', task['version'], '--source', str(destination), '--remote', 'origin', '--push'])
        branch = 'edidada/' + task['name'] + '-labs'
        run(['git', 'checkout', '-b', branch], destination)
        result.update(repository='edidada/' + task['name'], publication_kind='official-archive-import',
                      fork='https://github.com/edidada/' + task['name'], local_path=str(destination), work_branch=branch,
                      local_commit=run(['git', 'rev-parse', 'HEAD'], destination), archives=locks, verified_at=date.today().isoformat(),
                      checkout_status='已导入官方发行包并建立实验分支', labs_status='未实现；仅导入官方 starter')
    except Exception as exc:
        result['error'] = str(exc)
    print(json.dumps({'event': 'mirror-result', 'course': task['course'], 'error': result.get('error'), 'path': str(destination)}, ensure_ascii=False), flush=True)
    return result


if __name__ == '__main__':
    saved = ROOT / '.git/csdiy-cache/archive-import-results.json'
    previous = json.loads(saved.read_text(encoding='utf-8')) if saved.exists() else []
    completed = {r['course']: r for r in previous if not r.get('error')}
    remaining = [t for t in TASKS if t['course'] not in completed]
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        results = list(completed.values()) + list(pool.map(import_course, remaining))
    (ROOT / '.git/csdiy-cache/archive-import-results.json').write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')
