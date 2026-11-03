"""Import public instructor-linked notebooks, with hashes and no execution."""
import concurrent.futures
import hashlib
import json
from datetime import date
from pathlib import Path
import re
import subprocess
import urllib.request

ROOT = Path(__file__).resolve().parents[2]
DEST = Path('D:/develops/git/github/py/ntu-ml-2026')

def fetch(item):
    ident = re.search(r'/drive/([^?#]+)', item['url'])[1]
    url = 'https://drive.google.com/uc?export=download&id=' + ident
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 CourseSourceImport'})
    with urllib.request.urlopen(req, timeout=30) as response:
        payload = response.read(20_000_001)
    assert len(payload) <= 20_000_000, item['name']
    notebook = json.loads(payload)
    assert notebook.get('nbformat') == 4 and isinstance(notebook.get('cells'), list), item['name']
    path = DEST / (item['name'] + '.ipynb')
    if path.exists() and path.read_bytes() != payload:
        raise RuntimeError('Existing notebook differs; preserved: ' + str(path))
    path.write_bytes(payload)
    print('Imported', item['name'], len(payload), 'bytes', flush=True)
    return dict(**item, export_url=url, bytes=len(payload), sha256=hashlib.sha256(payload).hexdigest())

def run(args):
    return subprocess.check_output(args, cwd=DEST, text=True, encoding='utf-8').strip()

if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument('--manifest', type=Path, default=Path(__file__).with_name('ntu-2026-notebooks.json'))
    parser.add_argument('--repository', default='ntu-ml-2026')
    parser.add_argument('--course', default='LHY')
    parser.add_argument('--evidence', default='https://speech.ee.ntu.edu.tw/~hylee/ml/2026-spring.php')
    parser.add_argument('--version', default='Spring 2026 official tutorial and HW1-HW10 Colab notebooks')
    args = parser.parse_args()
    assert re.fullmatch(r'[a-zA-Z0-9_-]+', args.repository)
    DEST = Path('D:/develops/git/github/py') / args.repository
    if DEST.exists():
        raise RuntimeError('Existing workspace preserved; do not re-import over lab work')
    DEST.mkdir()
    items = json.loads(args.manifest.read_text(encoding='utf-8'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        records = list(pool.map(fetch, items))
    source = dict(publication_kind='official-notebook-import', evidence=args.evidence, imported_at=date.today().isoformat(), notebooks=records)
    (DEST / 'SOURCE.json').write_text(json.dumps(source, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    (DEST / '.gitignore').write_text('.DS_Store\n._*\n__pycache__/\n.ipynb_checkpoints/\n.venv/\n', encoding='utf-8')
    (DEST / 'README-source.md').write_text('# Official course notebooks\n\nPublic instructor-linked notebooks imported from Google Drive. SOURCE.json records original links and hashes. This is an imported mirror, not a GitHub fork. No homework execution or score is claimed.\n', encoding='utf-8')
    run(['git','init','-b','main']); run(['git','add','.']); run(['git','commit','-m','Import official course notebooks with source hashes'])
    run(['gh','repo','create','edidada/' + args.repository,'--public','--description',args.version,'--source','.','--remote','origin','--push'])
    run(['git','switch','-c','edidada/' + args.repository + '-labs'])
    result = dict(course=args.course, repository='edidada/' + args.repository, fork='https://github.com/edidada/' + args.repository, publication_kind='official-notebook-import', language='py', version=args.version, evidence=source['evidence'], notebooks=records, local_path=str(DEST), local_commit=run(['git','rev-parse','HEAD']), work_branch='edidada/' + args.repository + '-labs', verified_at=date.today().isoformat(), checkout_status=str(len(records)) + ' notebooks imported with hashes', labs_status='未实现；仅导入官方笔记本')
    (ROOT / ('.git/csdiy-cache/' + args.repository + '-result.json')).write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')
