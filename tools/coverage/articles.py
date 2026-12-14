"""Article lists of modelled acts, and article-level coverage.

The denominator of article-level coverage is the list of articles in force of each act, read from
the latest consolidated version of the act on CELLAR, or from the original text when the act was
never consolidated. The numerator is the hand-reviewed lists under tools/coverage/articles/*.json
(format in tools/coverage/articles/README.md).

Consolidated versions: CELLAR works of type act_consolidated linked to the basic act by the CDM
property cdm:act_consolidated_based_on_resource_legal, with their date cdm:act_consolidated_date
(SPARQL endpoint https://publications.europa.eu/webapi/rdf/sparql). The latest version dated on
or before today with an English expression is used (later ones anticipate future amendments).
The English text is
fetched from http://publications.europa.eu/resource/celex/<CELEX> (content negotiation, XHTML
for recent texts, HTML for old ones). In structured XHTML, each numbered article has its own
subdivision in the enacting terms. Older or incompletely marked texts use the line-based
heuristic up to the first annex. Empty articles and deletion placeholders are excluded.
If CELLAR returns 404 for a consolidation in HTML, try its English Formex archive before
falling back to an older version. Only a single matching consolidated act is supported.

Each result is cached as tools/coverage/data/articles/<CELEX>.json (plain JSON, committed), so
reruns are offline; --refresh refetches.

Usage:
  python3 -I tools/coverage/articles.py fetch <CELEX>... [--refresh]
  python3 -I tools/coverage/articles.py fetch --modelled [--refresh]
  python3 -I tools/coverage/articles.py summary [<CELEX>...]
"""

import ast
import glob
import html.parser
import io
import json
import os
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(HERE, "data", "articles")
COVERED = os.path.join(HERE, "articles")
ENDPOINT = "https://publications.europa.eu/webapi/rdf/sparql"
RESOURCE = "http://publications.europa.eu/resource/celex/"
HEADERS = {"Accept": "application/xhtml+xml, text/html;q=0.9", "Accept-Language": "eng"}
PAUSE = 1.0
TODAY = time.strftime("%Y-%m-%d")

stats = {"requests": 0}


def log(*a):
    print(*a, file=sys.stderr, flush=True)


def http_get(url, headers, tries=3):
    for i in range(tries):
        if stats["requests"]:
            time.sleep(PAUSE)
        stats["requests"] += 1
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=300) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code in (404, 406) or i == tries - 1:
                raise
            log(f"  retry after error: {e}")
        except Exception as e:
            if i == tries - 1:
                raise
            log(f"  retry after error: {e}")
        time.sleep(5 * (i + 1))


# ---------------------------------------------------------------- consolidated versions

def consolidated_versions(celexes):
    """Consolidations with an English expression, sorted by date for each basic act."""
    out = {c: [] for c in celexes}
    xs = sorted(celexes)
    for i in range(0, len(xs), 40):
        values = " ".join(f'"{c}"^^<http://www.w3.org/2001/XMLSchema#string>' for c in xs[i:i + 40])
        query = ("PREFIX cdm: <http://publications.europa.eu/ontology/cdm#>\n"
                 f"SELECT DISTINCT ?c ?cc ?d WHERE {{ VALUES ?c {{ {values} }}\n"
                 "?w cdm:resource_legal_id_celex ?c .\n"
                 "?v cdm:act_consolidated_based_on_resource_legal ?w ;\n"
                 "   cdm:resource_legal_id_celex ?cc ; cdm:act_consolidated_date ?d .\n"
                 "?e cdm:expression_belongs_to_work ?v ;\n"
                 "   cdm:expression_uses_language <http://publications.europa.eu/resource/authority/language/ENG> . }")
        url = ENDPOINT + "?" + urllib.parse.urlencode({"query": query})
        body = http_get(url, {"Accept": "application/sparql-results+json"})
        for r in json.loads(body)["results"]["bindings"]:
            out[r["c"]["value"]].append((r["d"]["value"][:10], r["cc"]["value"]))
    for c in out:
        out[c].sort()
    return out


# ---------------------------------------------------------------- HTML to lines

BLOCK = {"p", "div", "td", "th", "tr", "br", "li", "h1", "h2", "h3", "h4", "h5", "h6", "table",
         "dt", "dd", "hr", "body", "title"}


class Lines(html.parser.HTMLParser):
    def __init__(self, mark_quotes=False):
        super().__init__(convert_charrefs=True)
        self.mark_quotes = mark_quotes
        self.lines, self.cur, self.skip = [], [], 0

    def flush(self):
        s = " ".join("".join(self.cur).split())
        if s:
            self.lines.append(s)
        self.cur = []

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style", "head"):
            self.skip += 1
        elif tag in BLOCK:
            self.flush()
            if self.mark_quotes and tag == "p" and dict(attrs).get("class") == "title-article-quoted":
                # Mark this occurrence alone. A later real heading can reuse the same number.
                self.cur.append("‘")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "head"):
            self.skip = max(0, self.skip - 1)
        elif tag in BLOCK:
            self.flush()

    def handle_data(self, d):
        if not self.skip:
            self.cur.append(d.replace("\xa0", " "))


def text_lines(body, *, mark_quotes=False):
    p = Lines(mark_quotes)
    p.feed(body.decode("utf-8", "replace"))
    p.close()
    p.flush()
    return p.lines


# Amendment markers of consolidated texts: ▼B, ▼M12, ►C1, ◄, ▼A1 ...
MARK_RE = re.compile(r"[▼►◄]\s*(?:[A-Z]{1,2}\d*)?")
# "Article32" (no space) occurs in old consolidations.
HEAD_RE = re.compile(r"^Article\s*(\d+)\s*([a-z]{0,3})$", re.I)
# A heading-like line right after a list marker ("(a)", "1.", a dash) is a list item.
ITEM_RE = re.compile(r"^(\(?[0-9a-z]{1,4}[.)]|[\u2014\u2013-])$")
ANNEX_RE = re.compile(r"^(ANNEX|Annex|APPENDIX|CORRELATION TABLE)\b"
                      r"(\s+[IVXLC]+[a-z]?|\s+[A-Z0-9]+|\s*\d*)?\s*$")
DELETED_RE = re.compile(r"^[\s_\-\u2013\u2014.\u2026]*$"
                        r"|^[(\[]?(deleted|repealed|omitted)[)\]]?\.?$", re.I)


def clean(line):
    return " ".join(MARK_RE.sub(" ", line).split())


# Old HTML texts sometimes glue a heading to the end of the previous paragraph.
GLUED_RE = re.compile(r"^(.*[.;:])\s+(Article\s+\d+\s*[a-z]{0,3})$")
# Old consolidations follow a heading with footnote references: "Article 45 (11) (14)",
# "Article 39 (11)(14)", "Article 82 (B)", "Article 95 ( 3 )".
NOTES_RE = re.compile(r"^(Article\s+\d+\s*[a-z]{0,3})(?:\s*\(\s*(?:\d+|[A-Za-z])\s*\))+$",
                      re.I)


# Old consolidations print a deleted article as "…" followed by the titles of the next
# chapter or article ("Article 87", "…", "Implementation of Article 74 of the Regulation").
TITLE_MAX = 150
ELLIPSIS_RE = re.compile(r"^(\u2026|\.\.\.)$")


def deleted_under_titles(body):
    """An ellipsis mark with only short unpunctuated title lines around it."""
    marks = [x for x in body if ELLIPSIS_RE.match(x)]
    rest = [x for x in body if not ELLIPSIS_RE.match(x)]
    return bool(marks) and all(len(x) <= TITLE_MAX and not x.endswith((".", ";", ":", ","))
                               for x in rest)


def parse_articles(lines):
    """(articles in force, deleted articles) from the text lines of an act."""
    out = []
    for x in map(clean, lines):
        x = NOTES_RE.sub(r"\1", x)
        m = GLUED_RE.match(x)
        out.extend(m.groups() if m else [x])
    lines = [x for x in out if x]
    heads = []  # (index, id)
    for i, x in enumerate(lines):
        m = HEAD_RE.match(x)
        if m and not (i and ITEM_RE.match(lines[i - 1])):
            heads.append((i, m.group(1) + m.group(2).lower()))
        elif heads and ANNEX_RE.match(x) and heads[-1][0] != i - 1:  # not a subtitle
            heads.append((i, None))
            break
    arts, deleted, seen = [], [], set()
    for k, (i, aid) in enumerate(heads):
        if aid is None:
            break
        if aid in seen:  # repeated heading: quoted or annexed text
            continue
        seen.add(aid)
        end = heads[k + 1][0] if k + 1 < len(heads) else len(lines)
        body = [x for x in lines[i + 1:end] if x]
        if not body or all(DELETED_RE.match(x) for x in body) or deleted_under_titles(body):
            deleted.append(aid)
        else:
            arts.append(aid)
    return arts, deleted


def quoted_oj_headings(article):
    """Recognise a quoted replacement spanning numbered divs in one OJ amendment cell.

    In 32020L1057 Art. 2(11) only the first heading opens the quotation. Later
    headings look like real articles, and the closing quote follows a footnote.
    Require matching numeric wrappers, both quotation boundaries and one cell.
    Leave any ambiguous heading unmatched so document_articles falls back.
    """
    def closed(block):
        return re.search(r'’[;.]?"?$', clean("".join(block.itertext())))

    for cell in article.iter():
        if cell.tag.split("}")[-1] != "td":
            continue
        titles = []
        for block in cell:
            if titles and block.get("class") == "oj-note":
                if closed(block):
                    yield from titles
                    break
                continue
            if (block.tag.split("}")[-1] != "div" or not len(block)
                    or block[0].get("class") != "oj-ti-art"):
                if titles:
                    break
                continue
            title = block[0]
            text = clean("".join(title.itertext()))
            if text.startswith("‘") != (not titles):
                break
            match = HEAD_RE.fullmatch(text.removeprefix("‘"))
            wrapper = re.fullmatch(r"0*(\d+)([a-z]{0,3})", block.get("id", ""), re.I)
            if (not match or not wrapper or match[1] != wrapper[1]
                    or match[2].lower() != wrapper[2].lower()):
                break
            titles.append((title, match[1] + match[2].lower()))
            if closed(block):
                yield from titles
                break


def legacy_articles(body, fallback):
    """Some older consolidations mark quoted titles but have no ELI subdivisions."""
    if b"title-article-quoted" not in body or b"title-article-norm" not in body:
        return fallback
    try:
        root = ET.fromstring(body).find(".//{*}body")
    except (ET.ParseError, LookupError, ValueError):
        return fallback
    if root is None:
        return fallback
    # In 02018R1861-20210803 only the first of two quoted headings carries an
    # opening quotation mark. Trust the classes only if the direct body headings
    # independently account for the complete list produced by the second scan.
    own = []
    for element in root:
        if element.get("class") == "title-article-norm":
            match = HEAD_RE.fullmatch(clean("".join(element.itertext())))
            if not match:
                return fallback
            own.append(match[1] + match[2].lower())
    if not own or len(own) != len(set(own)):
        return fallback
    live, deleted = parse_articles(text_lines(body, mark_quotes=True))
    if set(live + deleted) != set(own):
        return fallback
    return live, deleted


def document_articles(body):
    """Use complete CELLAR article boundaries when they account for the line-based headings."""
    fallback = parse_articles(text_lines(body))
    if b"eli-subdivision" not in body:
        return legacy_articles(body, fallback)
    try:
        enacting = ET.fromstring(body).find(".//*[@id='enc_1']")
    except (ET.ParseError, LookupError, ValueError):
        return fallback
    if enacting is None:
        return fallback

    def heading_id(element):
        match = HEAD_RE.fullmatch(clean("".join(element.itertext())))
        return match[1] + match[2].lower() if match else None

    heading_classes = {"title-article-norm", "oj-ti-art"}
    headings = {e for e in enacting.iter() if e.get("class") in heading_classes}
    matched, quoted, own = set(), set(), {}
    for element in enacting.iter():
        article_id = element.get("id", "")
        if not re.fullmatch(r"art_\d+[a-z]{0,3}", article_id):
            continue
        if element.get("class") != "eli-subdivision":
            return fallback
        aid = article_id[4:]
        titles = [child for child in element if child in headings]
        if len(titles) != 1 or heading_id(titles[0]) != aid or aid in own:
            return fallback
        title = titles[0]
        matched.add(title)
        if clean(element.text or "") or any(clean(child.tail or "") for child in element):
            return fallback
        contents = [clean("".join(child.itertext())) for child in element if child is not title]
        if not any(contents):  # The body may have spilled outside its wrapper.
            return fallback
        own[aid] = all(DELETED_RE.fullmatch(line) for line in contents)
        quoted.update(heading_id(e) for e in element.iter() if e.get("class") == "title-article-quoted")
        for nested_title, nested_id in quoted_oj_headings(element):
            matched.add(nested_title)
            quoted.add(nested_id)

    # Every substantive heading must be matched, including in mixed older documents. A quoted
    # number may also identify a genuine article with its own subdivision elsewhere in the act.
    flat_ids = set(fallback[0] + fallback[1])
    if not own or matched != headings or not (own.keys() <= flat_ids <= own.keys() | quoted):
        return fallback
    return ([a for a, deleted in own.items() if not deleted],
            [a for a, deleted in own.items() if deleted])


# ---------------------------------------------------------------- article lists (cached)

def cache_path(celex):
    return os.path.join(CACHE, f"{celex}.json")


def write_json(path, obj):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(obj, f, indent=2, ensure_ascii=False)
        f.write("\n")


def formex_articles(archive, version):
    """Stream the enacting terms of a single English Formex consolidation, not its annexes."""
    with zipfile.ZipFile(io.BytesIO(archive)) as bundle:
        docs = [f for f in bundle.infolist()
                if f.filename.endswith(".xml") and not f.filename.endswith(".doc.xml")]
        if len(docs) != 1:
            raise ValueError("expected one Formex document")
        with bundle.open(docs[0]) as source:
            return _formex_terms(source, version)


def _formex_terms(source, version):
    path, articles, deleted, seen = [], [], [], set()
    # CLG.MDFO and CLG.MDFC are paired XML processing instructions. A deletion
    # can span several sibling articles or an entire division. A deletion that
    # starts inside an article (e.g. paragraphs 1 and 2 of Art. 28 of 396/2005)
    # does not delete the article.
    spans = set()
    terms = ["CONS.ACT", "CONS.DOC", "ENACTING.TERMS"]
    matched = english = False
    for event, elem in ET.iterparse(source, events=("start", "end", "pi")):
        if event == "pi":
            if elem.text.startswith(("CLG.MDFO ", "CLG.MDFC ")):
                marker = ET.fromstring("<" + elem.text + "/>")
                if marker.tag == "CLG.MDFO" and marker.get("ACTION") == "DELETED":
                    spans.add(marker.attrib["ID"])
                elif marker.tag == "CLG.MDFC":
                    spans.discard(marker.attrib["IDREF"])
            continue
        if event == "start":
            path.append(elem.tag)
            if path == ["CONS.ACT", "INFO.CONSLEG"]:
                matched = version == "0{}-{}".format(elem.get("CONSLEG.REF"), elem.get("START.DATE"))
            elif path[:3] == terms and elem.tag == "ARTICLE":
                if any(tag != "DIVISION" for tag in path[3:-1]):
                    raise ValueError("unexpected nested Formex article")
                ident = elem.attrib["IDENTIFIER"]
                if not re.fullmatch(r"0*[1-9][0-9]*[a-zA-Z]{0,3}", ident):
                    raise ValueError("unsupported Formex article identifier")
                aid = ident.lstrip("0").lower()
                if aid in seen:
                    raise ValueError("duplicate Formex article")
                seen.add(aid)
                at_start = spans.copy()
            continue
        if path[:3] == terms and elem.tag == "ARTICLE":
            if spans != at_start:
                raise ValueError("deletion crosses a Formex article boundary")
            # Some consolidations keep the heading and print just "(deleted)" as the body.
            contents = [clean("".join(child.itertext())) for child in elem
                        if child.tag not in ("TI.ART", "STI.ART")]
            omitted = all(DELETED_RE.fullmatch(line) for line in contents)
            (deleted if spans or omitted else articles).append(aid)
        if path == ["CONS.ACT", "CONS.DOC", "BIB.INSTANCE", "LG.DOC"]:
            english = elem.text == "EN"
        if path == terms:
            if not (matched and english and articles) or spans:
                raise ValueError("mismatched or incomplete Formex consolidation")
            return articles, deleted
        path.pop()
        if "ARTICLE" not in path:
            elem.clear()
    raise ValueError("missing Formex enacting terms")


def fetch_document(version):
    """Keep the original HTML path unless this specific consolidation has no HTML."""
    try:
        body = http_get(RESOURCE + version, HEADERS)
    except urllib.error.HTTPError as error:
        if error.code != 404 or not version.startswith("0"):
            raise
        log(f"  {version}: HTML unavailable, trying Formex")
        archive = http_get(RESOURCE + version, {"Accept": "application/zip;mtype=fmx4",
                                                "Accept-Language": "eng"})
        return formex_articles(archive, version)
    return document_articles(body)


def fetch(celexes, refresh=False, versions=None):
    """Fetch and cache the article lists of the given basic acts; returns {celex: result}."""
    todo = [c for c in celexes if refresh or not os.path.exists(cache_path(c))]
    out = {c: read_cache(c) for c in celexes if c not in todo}
    if not todo:
        return out
    if versions is None:
        log(f"  consolidated versions of {len(todo)} acts")
        versions = consolidated_versions(todo)
    for n, c in enumerate(todo, 1):
        cands = [cc for d, cc in reversed(versions.get(c, [])) if d <= TODAY][:2] + [c]
        res = None
        for v in cands:
            try:
                arts, deleted = fetch_document(v)
            except Exception as e:
                log(f"  {c}: {v} not fetched ({e})")
                continue
            if arts:
                res = {"version": v, "articles": arts, "deleted": deleted}
                break
            log(f"  {c}: no article headings in {v}")
        if res is None:
            log(f"  [{n}/{len(todo)}] {c}: FAILED")
            continue
        write_json(cache_path(c), res)
        out[c] = res
        log(f"  [{n}/{len(todo)}] {c}: {len(res['articles'])} articles from {res['version']}"
            + (f", {len(res['deleted'])} deleted" if res["deleted"] else ""))
    return out


def read_cache(celex):
    with open(cache_path(celex), encoding="utf-8") as f:
        return json.load(f)


def article_ids(celex, refresh=False):
    """{"version": CELEX of the text used, "articles": [ids in force], "deleted": [...]}."""
    return fetch([celex], refresh).get(celex)


# ---------------------------------------------------------------- covered lists

def load_covered():
    """Merge tools/coverage/articles/*.json; the same CELEX in two files is an error."""
    out, where = {}, {}
    for path in sorted(glob.glob(os.path.join(COVERED, "*.json"))):
        with open(path, encoding="utf-8") as f:
            data = json.load(f)
        for celex, entry in data.items():
            if celex in out and out[celex] != entry:
                raise SystemExit(f"error: conflicting entries for {celex} in "
                                 f"{where[celex]} and {os.path.basename(path)}")
            out[celex], where[celex] = entry, os.path.basename(path)
    return out


_covered = None


def summary(celex):
    """{"total", "covered", "partly", "complete", "version"} for an act with a covered list, or
    None. The cached article list is the denominator (offline: None if it is not cached)."""
    global _covered
    if _covered is None:
        _covered = load_covered()
    entry = _covered.get(celex)
    if entry is None or not os.path.exists(cache_path(celex)):
        return None
    ref = read_cache(celex)
    arts = ref["articles"]
    if entry.get("articles") is not None and entry["articles"] != arts:
        extra = [a for a in entry["articles"] if a not in arts]
        missing = [a for a in arts if a not in entry["articles"]]
        log(f"warning: {celex}: hand article list differs from {ref['version']}"
            + (f"; not in text: {', '.join(extra)}" if extra else "")
            + (f"; not in hand list: {', '.join(missing)}" if missing else ""))
    covered = [a for a in entry.get("covered", []) if a in arts]
    partly = [a for a in entry.get("partly", []) if a in arts and a not in covered]
    return {"total": len(arts), "covered": len(covered), "partly": len(partly),
            "complete": len(covered) == len(arts), "version": ref["version"]}


# ---------------------------------------------------------------- MODELLED keys (no import)

def modelled():
    """{celex: modules string} of the MODELLED dict in coverage.py, read with ast."""
    with open(os.path.join(HERE, "coverage.py"), encoding="utf-8") as f:
        tree = ast.parse(f.read())
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(getattr(t, "id", None) == "MODELLED"
                                                for t in node.targets):
            d = ast.literal_eval(node.value)
            return {k: v[1] for k, v in d.items()}
    raise SystemExit("error: MODELLED not found in coverage.py")


def main(argv):
    refresh = "--refresh" in argv
    args = [a for a in argv if not a.startswith("--")]
    if not args or args[0] not in ("fetch", "summary"):
        raise SystemExit(__doc__)
    if args[0] == "fetch":
        celexes = sorted(modelled()) if "--modelled" in argv else args[1:]
        if not celexes:
            raise SystemExit("error: no CELEX given")
        res = fetch(celexes, refresh)
        failed = [c for c in celexes if c not in res]
        log(f"{len(res)} acts cached, {stats['requests']} requests"
            + (f"; failed: {', '.join(failed)}" if failed else ""))
        return 1 if failed else 0
    celexes = args[1:] or sorted(load_covered())
    for c in celexes:
        print(c, json.dumps(summary(c)))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
