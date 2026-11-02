"""Reproducible inventory of the explicitly requested course list."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CATALOG = ROOT / 'courses/csdiy-lab-catalog.json'
IDS = 'CS61B,Algo,6.006,6.046,CS170,6031,CS169,17803,CSAPP,CS110,N2T,CS61C,DDCA,CA,MIT6.S081,CS162,NJUOS,HITOS,CS149,MIT6.824,CS161,MIT6.1600,MIT6.858,CSE365,CSE466,SEEDLabs,CS168,CS144,topdown_ustc,topdown,CS186,15445,CS122,CS346,15799,PKU-Compilers,CS143,NJU-Compilers,CS420,USTC-Compilers,SJTU-Compilers,CS242,NJU-SoftwareAnalysis,PKU-SoftwareAnalysis,Cambridge-Semantics,GAMES101,GAMES202,GAMES103,CS148,15462,USTC-CG,mitweb,CS142,fullstackopen,CS571,Data100,NeuralNets-ZeroToHero,CS50AI,CS188,ML,CS229,CS189,CMU15-442,AICS,CMU10-414,EML,MLC,CSE234,CS230,LHY,CMU11-785,MIT6-7960,NYU-DLSP21,EECS498-007,CS231,CS224n,CS224w,CS285,MIT6.S184,CMU10-708,STAT8201,STA4273,CS229M'.split(',')


def initialize():
    text = (ROOT / '其他在线课程/csdiy.md').read_text(encoding='utf-8-sig').split('<!-- csdiy-lab-catalog:start -->')[0]
    index = (ROOT / 'courses/csdiy-lab-repositories.md').read_text(encoding='utf-8-sig')
    sections = {m.group(1): m.group(2) for m in re.finditer(r'^### ([^\n]+)\n(.*?)(?=^### |\Z)', index, re.M | re.S)}
    titles = []
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith(('#', 'http')) or line == 'Web开发':
            continue
        if not re.search(r'[A-Za-z0-9:]', line) and line != '智能计算系统':
            continue
        titles.append(line)
    assert len(titles) == len(IDS), (len(titles), len(IDS))
    entries = []
    for title, key in zip(titles, IDS):
        section = sections[key]
        starters = []
        for line in section.splitlines():
            if line.startswith('- 实验起点：'):
                starters += re.findall(r'https://github.com/([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)', line)
        entries.append(dict(id=key, title=title, csdiy=re.search(r'\[csdiy 来源\]\(([^)]+)\)', section).group(1),
                            course_urls=re.findall(r'\[入口 \d+\]\(([^)]+)\)', section), candidate_repositories=starters,
                            verified_repositories=[], status='待核实最新期次', labs_status='未开始', verified_at=None))
    save(dict(as_of='2026-11-02', scope='原 csdiy.md 中 83 门明确课程；学习路线图和大语言模型为主题入口，另列待展开', courses=entries))


def save(data):
    CATALOG.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    if not CATALOG.exists():
        initialize()
    print(len(json.loads(CATALOG.read_text(encoding='utf-8'))['courses']))
