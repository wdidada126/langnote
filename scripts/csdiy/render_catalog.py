"""Append a generated, explicitly incomplete progress table without rewriting user notes."""
import json
from pathlib import Path
from catalog import CATALOG, ROOT

START = '<!-- csdiy-lab-catalog:start -->'
END = '<!-- csdiy-lab-catalog:end -->'


def render():
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    lines = [START, '', '## 课程 Lab 源码与实验进度（2026-11-02 核实）', '',
             '本表逐门对应上面的 **83 门具体课程**，保留原清单。`学习路线图` 和 `大语言模型` 是主题入口，未擅自替换成某一门课程。', '',
             '选择顺序：最新已公开的同名课程期次 → 当期官方模板 → 官方滚动仓库；GitHub 最近一次 push 不能单独证明课程期次最新。历史模板、讲义、演示实现与实验起点分别注明。没有公开 GitHub starter 的课程保留官方入口，未把社区答案冒充模板。', '',
             '**状态边界：fork/clone/建立分支只代表工作区准备完成；只有实验实现、对应测试通过并有报告，才登记为已验收。当前表仍有待核实和未实现项，不能理解成全部课程已完成。**', '',
             '[机器可读台账](../courses/csdiy-lab-catalog.json) · [完整旧索引及下载入口](../courses/csdiy-lab-repositories.md)', '',
             '| # | 课程 | 期次 / 官方入口 | 已核实 GitHub Lab 与 edidada fork | 本地目录 / 分支 | 实验与验证 |',
             '| ---: | --- | --- | --- | --- | --- |']
    for i, course in enumerate(data['courses'], 1):
        repos = course['verified_repositories']
        urls = course.get('reviewed_course_urls') or course['course_urls'] or [course['csdiy']]
        source = '[课程入口](' + urls[0] + ')'
        if repos:
            version = '<br>'.join(dict.fromkeys(r['version'] for r in repos)) + '<br>' + source
            repositories = '<br>'.join('[' + r['repository'] + '](https://github.com/' + r['repository'] + ')' +
                                      (' → [' + ('镜像' if r.get('publication_kind') in ('official-archive-import', 'official-git-mirror', 'official-notebook-import') else 'fork') + '](' + r['fork'] + ')' if r.get('fork') else '') +
                                      ('<br>基线 `' + r['source_commit'][:12] + '`' if r.get('source_commit') else '') for r in repos)
            local = '<br>'.join('`' + r.get('local_path', '尚未克隆') + '`' +
                               ('<br>`' + r['work_branch'] + '`' if r.get('work_branch') else '') for r in repos)
            status = course.get('labs_status', '未开始')
            if any('error' in r for r in repos):
                status += '；部分工作区有错误，见台账'
        else:
            version = course.get('version_note', '最新公开期次待进一步核实') + '<br>' + source
            repositories = course.get('repository_note', '当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认')
            local = '未建立实验工作区'
            status = course.get('labs_status', '未开始')
        if course.get('lab_results'):
            status += '<br>' + '<br>'.join('[' + r['lab'] + '](' + r['report'] + ')：' + r['status'] +
                                         (' [Actions](' + r['run_url'] + ')' if r.get('run_url') else '') for r in course['lab_results'])
        fields = [str(i), course['title'], version, repositories, local, status]
        lines.append('| ' + ' | '.join(f.replace('|', '\\|').replace('\n', ' ') for f in fields) + ' |')
    lines += ['', '### 复核与执行规则', '',
              '- 源码按主要实验语言放入 `D:\\develops\\git\\github\\rust`、`py`、`java`、`cpp`、`c`、`go`、`js`、`asm`、`verilog` 等目录；多语言实验在各 Lab 报告中说明。',
              '- 实验分支使用 `edidada/<lab>`，每个 lab 独立 GitHub Actions yml；Java 使用 JDK17，提供 Maven 与 Gradle。',
              '- 完整基线 SHA、官方来源、fork 父仓库、本地路径、错误和未完成范围记录在机器可读台账中。',
              '- 现有 checkout 的 origin 不匹配时不覆盖；已有工作区不自动切分支或重置。',
              '- GPU、FPGA、Trainium、校内服务、付费平台等条件只在真实执行后登记；不将 synthetic/smoke 测试等同于完整实验。', '', END]
    target = ROOT / '其他在线课程/csdiy.md'
    original = target.read_text(encoding='utf-8-sig')
    block = '\n'.join(lines)
    if START in original:
        before, rest = original.split(START, 1)
        _, after = rest.split(END, 1)
        output = before + block + after
    else:
        output = original.rstrip() + '\n\n' + block + '\n'
    target.write_text(output, encoding='utf-8')
    print('Rendered', len(data['courses']), 'course rows; original notes preserved')


if __name__ == '__main__':
    render()
