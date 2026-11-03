"""Check the course index without network access or changing repositories."""
import ast
import json
from pathlib import Path
from catalog import CATALOG, IDS, ROOT

data = json.loads(CATALOG.read_text(encoding='utf-8'))
assert [c['id'] for c in data['courses']] == IDS
for course in data['courses']:
    for repo in course['verified_repositories']:
        assert repo.get('repository') and repo.get('version') and repo.get('evidence'), repo
        if repo.get('local_commit'):
            assert len(repo['local_commit']) == 40, repo
            assert repo.get('work_branch', '').startswith('edidada/') or repo.get('checkout_status', '').startswith('已有 checkout'), repo
    for result in course.get('lab_results', []):
        assert result.get('commit') and result.get('report') and result.get('run_url'), result
for source in Path(__file__).parent.glob('*.py'):
    ast.parse(source.read_text(encoding='utf-8'), filename=str(source))
for project in data.get('additional_projects', []):
    assert project.get('repository') and project.get('status') and (ROOT / project['report']).is_file()
    for result in project.get('results', []):
        assert len(result['commit']) == 40 and result.get('report') and result.get('run_url')
from render_catalog import render
before = (ROOT / '其他在线课程/csdiy.md').read_bytes()
render()
assert before == (ROOT / '其他在线课程/csdiy.md').read_bytes(), 'Run render_catalog.py and commit its output'
print('83 course rows, repository provenance, result links, Python syntax, and rendered index checked')
