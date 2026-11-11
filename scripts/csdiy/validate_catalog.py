"""Check the course index without network access or changing repositories."""
import ast
import json
import re
from pathlib import Path
from catalog import CATALOG, IDS, ROOT

data = json.loads(CATALOG.read_text(encoding='utf-8'))
assert [c['id'] for c in data['courses']] == IDS


def validate_results(results):
    for result in results:
        assert re.fullmatch(r'[0-9a-f]{40}', result.get('commit', '')), result
        assert result.get('report'), result
        assert re.fullmatch(r'https://github.com/[^/]+/[^/]+/actions/runs/[0-9]+',
                            result.get('run_url', '')), result
        report = result['report']
        assert report.startswith('https://github.com/') or (ROOT / report).is_file(), result


for course in data['courses']:
    assert 'labs_results' not in course, 'Use course.lab_results so renderer includes completed labs'
    for repo in course['verified_repositories']:
        assert 'labs_results' not in repo, 'Put completed results in course.lab_results, not repository.labs_results'
        assert repo.get('repository') and repo.get('version') and repo.get('evidence'), repo
        if repo.get('local_commit'):
            assert len(repo['local_commit']) == 40, repo
            assert repo.get('work_branch', '').startswith('edidada/') or repo.get('checkout_status', '').startswith('已有 checkout'), repo
    validate_results(course.get('lab_results', []))
for source in Path(__file__).parent.glob('*.py'):
    ast.parse(source.read_text(encoding='utf-8'), filename=str(source))
for project in data.get('additional_projects', []):
    assert project.get('repository') and project.get('status') and (ROOT / project['report']).is_file()
    validate_results(project.get('results', []))
from render_catalog import render
before = (ROOT / '其他在线课程/csdiy.md').read_bytes()
render()
assert before == (ROOT / '其他在线课程/csdiy.md').read_bytes(), 'Run render_catalog.py and commit its output'
print('83 course rows, repository provenance, result links, Python syntax, and rendered index checked')
