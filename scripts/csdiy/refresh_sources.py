"""Read the current CSDIY source documents, preserving evidence and failures."""
import base64
import concurrent.futures
import json
import re
import subprocess
from urllib.parse import unquote, urlparse
from catalog import ROOT, CATALOG, save

CACHE = ROOT / '.git/csdiy-cache'
CACHE.mkdir(exist_ok=True)


def gh_json(endpoint):
    result = subprocess.run(['gh', 'api', endpoint], capture_output=True, text=True, encoding='utf-8', timeout=60)
    if result.returncode:
        raise RuntimeError(result.stderr.strip())
    return json.loads(result.stdout)


def main():
    tree = gh_json('repos/PKUFlyingPig/cs-self-learning/git/trees/master?recursive=1')
    (CACHE / 'upstream-tree.json').write_text(json.dumps(tree, ensure_ascii=False), encoding='utf-8')
    paths = {x['path']: x for x in tree['tree'] if x['type'] == 'blob'}
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    data['csdiy_source_commit'] = tree['sha']

    def refresh(course):
        expected = 'docs/' + unquote(urlparse(course['csdiy']).path).strip('/') + '.md'
        item = paths.get(expected)
        if not item:
            course['source_error'] = 'Current CSDIY path not found: ' + expected
            return course
        try:
            blob = gh_json(f"repos/PKUFlyingPig/cs-self-learning/git/blobs/{item['sha']}")
            text = base64.b64decode(blob['content']).decode('utf-8-sig')
            (CACHE / (course['id'].replace('/', '-') + '.md')).write_text(text, encoding='utf-8')
            course['csdiy_source_path'] = expected
            course['csdiy_source_blob'] = item['sha']
            course['current_document_github_links'] = sorted(set(re.findall(r'https?://github.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(?:/[^\s)\]>\"]*)?', text)))
            course['current_document_urls'] = sorted(set(re.findall(r'https?://[^\s)\]>\"]+', text)))
            course['source_read_at'] = data['as_of']
        except Exception as exc:
            course['source_error'] = str(exc)
        return course

    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        data['courses'] = list(pool.map(refresh, data['courses']))
    save(data)
    print(json.dumps({'courses': len(data['courses']), 'read': sum('csdiy_source_blob' in c for c in data['courses']),
                      'errors': [{'id': c['id'], 'error': c['source_error']} for c in data['courses'] if 'source_error' in c]}, ensure_ascii=False))


if __name__ == '__main__':
    main()
