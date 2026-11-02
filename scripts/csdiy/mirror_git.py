"""Preserve official non-GitHub Git distributions as explicitly labeled mirrors."""
import concurrent.futures
import json
from pathlib import Path
import subprocess
from catalog import ROOT

TASKS = [
    dict(course='NJUOS', name='nju-os2026', language='c',
         url='https://git.nju.edu.cn/jyy/os2026.git', version='2026 官方 Git 镜像，非 GitHub fork',
         branch='edidada/M1', start_branch='M1', evidence='https://jyywiki.cn/OS/2026/labs/Labs.md'),
    dict(course='MIT6.S081', name='mit-xv6-labs-2026', language='c',
         url='git://g.csail.mit.edu/xv6-labs-2026', version='Fall 2026 官方 Git 镜像，非 GitHub fork',
         evidence='https://pdos.csail.mit.edu/6.828/2026/labs/util.html'),
    dict(course='MIT6.824', name='mit-65840-labs-2026', language='go',
         url='git://g.csail.mit.edu/6.5840-golabs-2026', version='Spring 2026 官方 Git 镜像，非 GitHub fork',
         evidence='https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html'),
]


def run(args, cwd=None):
    p = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if p.returncode:
        raise RuntimeError(p.stderr[-1200:])
    return p.stdout.strip()


def mirror(task):
    result = dict(task)
    dest = Path('D:/develops/git/github') / task['language'] / task['name']
    try:
        if dest.exists():
            if run(['git', 'remote', 'get-url', 'upstream'], dest) != task['url']:
                raise RuntimeError('Existing checkout has a different upstream; preserved')
            if run(['git', 'branch', '--show-current'], dest).startswith('edidada/'):
                raise RuntimeError('Existing lab checkout preserved; do not republish lab HEAD as upstream baseline')
            if run(['git', 'status', '--porcelain'], dest):
                raise RuntimeError('Existing checkout has uncommitted work; preserved')
            if run(['git', 'rev-parse', '--is-shallow-repository'], dest) == 'true':
                run(['git', 'fetch', '--unshallow', 'upstream'], dest)
        else:
            run(['git', 'clone', '--origin', 'upstream', task['url'], str(dest)])
        source_branch = run(['git', 'branch', '--show-current'], dest)
        source_commit = run(['git', 'rev-parse', 'HEAD'], dest)
        existing = subprocess.run(['gh', 'repo', 'view', 'edidada/' + task['name']], capture_output=True)
        if existing.returncode:
            run(['gh', 'repo', 'create', 'edidada/' + task['name'], '--public', '--description', task['version'],
                 '--source', str(dest), '--remote', 'origin', '--push'])
        else:
            origin = run(['git', 'remote', 'get-url', 'origin'], dest)
            if 'edidada/' + task['name'] not in origin:
                raise RuntimeError('Existing origin differs; preserved')
            run(['git', 'push', '-u', 'origin', 'HEAD:refs/heads/' + source_branch], dest)
        refs = run(['git', 'for-each-ref', '--format=%(refname:strip=3)', 'refs/remotes/upstream'], dest).splitlines()
        for branch in refs:
            if branch == 'HEAD' or branch == source_branch:
                continue
            run(['git', 'push', 'origin', 'refs/remotes/upstream/' + branch + ':refs/heads/' + branch], dest)
        task_branch = task.get('branch') or 'edidada/' + ('util' if task['course'] == 'MIT6.S081' else 'mapreduce')
        run(['git', 'checkout', '-b', task_branch, 'upstream/' + task.get('start_branch', source_branch)], dest)
        result.update(repository='edidada/' + task['name'], publication_kind='official-git-mirror',
                      fork='https://github.com/edidada/' + task['name'], local_path=str(dest), source_branch=source_branch,
                      source_commit=source_commit, local_commit=source_commit, work_branch=task_branch,
                      verified_at='2026-11-02', labs_status='未实现；官方 Git 镜像已建立',
                      checkout_status='已镜像当期所有公开分支')
    except Exception as exc:
        result['error'] = str(exc)
    print(json.dumps(result, ensure_ascii=False), flush=True)
    return result


if __name__ == '__main__':
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        results = list(pool.map(mirror, TASKS))
    (ROOT / '.git/csdiy-cache/git-mirror-results.json').write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')
