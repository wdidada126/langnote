"""Read official course entrypoints and report live links; never equate HTML access with lab completion."""
import concurrent.futures
import json
import re
import urllib.error
import urllib.parse
import urllib.request
from html.parser import HTMLParser
from catalog import CATALOG, save

OVERRIDES = {
    'CS61B': ['https://fa26.datastructur.es/'],
    'CS61C': ['https://cs61c.org/fa26/'],
    'CS170': ['https://cs170.org/'],
    '6031': ['https://web.mit.edu/6.102/www/sp26/'],
    'CS162': ['https://cs162.org/'],
    'MIT6.S081': ['https://pdos.csail.mit.edu/6.828/2026/'],
    'MIT6.824': ['https://pdos.csail.mit.edu/6.5840/'],
    'CS161': ['https://fa26.cs161.org/'],
    'CS186': ['https://cs186berkeley.net/'],
    'NJUOS': ['https://jyywiki.cn/OS/2026/'],
    'MIT6.1600': ['https://61600-labs.csail.mit.edu/'],
    'CSE365': ['https://pwn.college/cse365-f2026/'],
    'CSE466': ['https://pwn.college/'],
    'CS144': ['https://cs144.github.io/'],
    '15445': ['https://15445.courses.cs.cmu.edu/fall2026/'],
    'Data100': ['https://ds100.org/fa26/'],
    'CS50AI': ['https://cs50.harvard.edu/ai/projects/'],
    'CS188': ['https://inst.eecs.berkeley.edu/~cs188/'],
    'CS189': ['https://eecs189.org/fa26/'],
    'CS231': ['https://cs231n.stanford.edu/assignments.html'],
    'CS224n': ['https://web.stanford.edu/class/cs224n/'],
    'CS224w': ['https://web.stanford.edu/class/cs224w/'],
    'CMU10-414': ['https://dlsyscourse.org/assignments/'],
    'MIT6-7960': ['https://deeplearning6-7960.github.io/'],
    'MIT6.S184': ['https://diffusion.csail.mit.edu/'],
    'CS148': ['https://web.stanford.edu/class/cs148/summer26/assignments.html'],
    'mitweb': ['https://webdevelopment.mit.edu/'],
    'CMU10-708': ['https://andrejristeski.github.io/10708S26/'],
    'USTC-Compilers': ['https://ustc-compiler.github.io/2026fall/'],
    'SJTU-Compilers': ['https://ipads.sjtu.edu.cn/courses/compilers/'],
}


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag == 'a':
            self.links += [value for key, value in attrs if key == 'href' and value]


def read_page(url):
    if url.startswith('http://'):
        url = 'https://' + url[7:]
    request = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (compatible; CourseSourceAudit/1.0)'})
    try:
        with urllib.request.urlopen(request, timeout=20) as response:
            raw = response.read(2_000_000)
            html = raw.decode(response.headers.get_content_charset() or 'utf-8', errors='replace')
            resolved = response.url
            parser = Links()
            parser.feed(html)
            links = sorted(set(urllib.parse.urljoin(resolved, x) for x in parser.links))
            title = re.search(r'<title[^>]*>(.*?)</title>', html, re.S | re.I)
            return dict(url=url, resolved_url=resolved, http_status=response.status,
                        title=re.sub(r'\s+', ' ', title.group(1)).strip() if title else '',
                        github_links=[x for x in links if x.startswith('https://github.com/')],
                        downloadable_code=[x for x in links if re.search(r'\.(?:zip|tar\.gz|tgz)(?:[?#]|$)', x)],
                        lab_pages=[x for x in links if urllib.parse.urlparse(x).netloc == urllib.parse.urlparse(resolved).netloc
                                   and re.search(r'/(?:labs?|assignments?|projects?|psets?|homeworks?)(?:[/._-]|$)', urllib.parse.urlparse(x).path, re.I)][:30])
    except Exception as exc:
        return dict(url=url, error=str(exc))


def audit(course):
    urls = OVERRIDES.get(course['id'], course['course_urls'][:1])
    pages = [read_page(url) for url in urls]
    if pages and 'error' not in pages[0]:
        followed = [u for u in pages[0]['lab_pages'] if u not in urls][:2]
        pages += [read_page(url) for url in followed]
    course['official_page_audit'] = pages
    course['reviewed_course_urls'] = [p['url'] for p in pages if 'error' not in p]
    return course


if __name__ == '__main__':
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        data['courses'] = list(pool.map(audit, data['courses']))
    save(data)
    print(json.dumps({'courses': len(data['courses']), 'reachable': sum(bool(c['reviewed_course_urls']) for c in data['courses']),
                      'failed_entrypoints': [c['id'] for c in data['courses'] if not c['reviewed_course_urls']]}, ensure_ascii=False))
