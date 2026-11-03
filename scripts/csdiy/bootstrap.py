"""Fork selected official sources and clone without altering existing worktrees."""
import concurrent.futures
import json
from datetime import date
import re
import subprocess
from pathlib import Path
from catalog import CATALOG, ROOT, save

WORKSPACE = Path('D:/develops/git/github')


def command(args, check=True):
    p = subprocess.run(args, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if check and p.returncode:
        raise RuntimeError(' '.join(args[:4]) + ': ' + p.stderr[-1800:])
    return p


def api(endpoint, optional=False):
    p = command(['gh', 'api', endpoint], check=not optional)
    if p.returncode:
        if '404' in p.stderr:
            return None
        raise RuntimeError(p.stderr[-1000:])
    return json.loads(p.stdout)


def bootstrap(item):
    result = dict(item)
    try:
        if not re.fullmatch(r'[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+', item['repository']):
            raise ValueError('Invalid source repository')
        meta = api('repos/' + item['repository'])
        branch = item.get('branch', meta['default_branch'])
        head = api('repos/' + item['repository'] + '/commits/' + branch)['sha']
        result.update(source_commit=head, source_branch=branch, source_pushed_at=meta['pushed_at'], verified_at=date.today().isoformat())
        fork_name = item['fork_name']
        if not re.fullmatch(r'[A-Za-z0-9_.-]+', fork_name):
            raise ValueError('Invalid fork name')
        fork = api('repos/edidada/' + fork_name, optional=True)
        if fork is None:
            command(['gh', 'repo', 'fork', item['repository'], '--fork-name', fork_name, '--clone=false'])
            fork = api('repos/edidada/' + fork_name)
        if not fork.get('fork') or fork.get('parent', {}).get('full_name', '').lower() != meta['full_name'].lower():
            raise RuntimeError('Existing destination has a different parent; left unchanged')
        language = item['language']
        if language not in {'c', 'cpp', 'java', 'py', 'rust', 'js', 'go', 'verilog', 'asm', 'ruby', 'ocaml', 'scala', 'haskell', 'csharp'}:
            raise ValueError('Unknown language directory')
        dest = WORKSPACE / language / fork_name
        result.update(fork=fork['html_url'], local_path=str(dest), labs_status='未实现；仅建立源码工作区')
        print(json.dumps({'event': 'fork-ready', 'course': item['course'], 'repo': fork['full_name']}, ensure_ascii=False), flush=True)
        dest.parent.mkdir(exist_ok=True)
        if dest.exists():
            actual = command(['git', '-C', str(dest), 'remote', 'get-url', 'origin']).stdout.strip()
            if fork['full_name'].lower() not in actual.lower():
                raise RuntimeError('Local path has a different origin; left unchanged')
            result['checkout_status'] = '已有 checkout；未切换或修改工作区'
        else:
            command(['git', 'clone', '--depth', '1', '--branch', branch, 'https://github.com/' + fork['full_name'] + '.git', str(dest)])
            task_branch = 'edidada/' + re.sub(r'[^a-z0-9-]+', '-', item['course'].lower()).strip('-') + '-labs'
            command(['git', '-C', str(dest), 'checkout', '-b', task_branch])
            result.update(work_branch=task_branch, checkout_status='已克隆并建立实验分支')
        result['local_commit'] = command(['git', '-C', str(dest), 'rev-parse', 'HEAD']).stdout.strip()
        if result['local_commit'] != head:
            result['baseline_note'] = 'Fork/local HEAD differs from current upstream; inspect before implementation'
        print(json.dumps({'event': 'clone-ready', 'course': item['course'], 'repo': fork['full_name'], 'path': str(dest)}, ensure_ascii=False), flush=True)
    except Exception as exc:
        result['error'] = str(exc)
        print(json.dumps({'event': 'error', 'course': item['course'], 'repo': item['repository'], 'error': str(exc)}, ensure_ascii=False), flush=True)
    return result


def main():
    selected = json.loads((Path(__file__).parent / 'selected_sources.json').read_text(encoding='utf-8'))
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    by_id = {c['id']: c for c in data['courses']}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futures = [pool.submit(bootstrap, item) for item in selected
                   if not any(r.get('local_commit') and r['repository'] == item['repository']
                              for r in by_id[item['course']]['verified_repositories'])]
        for f in concurrent.futures.as_completed(futures):
            result = f.result()
            course = by_id[result['course']]
            rows = course['verified_repositories']
            rows[:] = [r for r in rows if r['repository'] != result['repository']]
            rows.append(result)
            course['verified_at'] = date.today().isoformat()
            course['status'] = '公开源码已核实；期次以各仓库说明为准'
            save(data)


if __name__ == '__main__':
    main()
