"""What people type into Google Play, and where our app comes up.

    python tool/store/keywords.py suggest              every market
    python tool/store/keywords.py suggest es-ES id-ID  only these
    python tool/store/keywords.py suggest es-ES --words gastos ahorro
    python tool/store/keywords.py rank

The words to try are in keywords.json, by language-COUNTRY. Results are printed
and saved in build/keywords/. No account needed, and no phone.

`suggest` asks for the completions the Play Store's own search box shows. They
prove that people type something, not how many do. It is not an official API: if
it stops working, open play.google.com, type the words and read the list.
How to choose from the results: docs/store_listing/KEYWORDS.md.
"""
import argparse
import html
import json
import pathlib
import re
import sys
import time
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor

HERE = pathlib.Path(__file__).resolve().parent
OUT = HERE.parent.parent / "build" / "keywords"
APP = "com.pranta.theaccountant"
sys.stdout.reconfigure(encoding="utf8")


def fetch(url, data=None):
    headers = {"User-Agent": "Mozilla/5.0"}
    if data:
        headers["Content-Type"] = "application/x-www-form-urlencoded;charset=UTF-8"
    for attempt in range(3):
        try:
            request = urllib.request.Request(url, data=data, headers=headers)
            return urllib.request.urlopen(request, timeout=25).read().decode()
        except OSError:
            if attempt == 2:
                raise
            time.sleep(3)


def suggest(word, hl, gl):
    query = json.dumps([[None, [word], [10], [2], 4]])
    body = "f.req=" + urllib.parse.quote(json.dumps([[["IJ4APc", query, None, "generic"]]]))
    text = fetch("https://play.google.com/_/PlayStoreUi/data/batchexecute"
                 f"?rpcids=IJ4APc&hl={hl}&gl={gl}", body.encode())
    try:
        found = json.loads(json.loads(text.split("\n", 2)[2])[0][2])
        return [x[0] for x in found[0][0]]
    except (TypeError, IndexError):
        return []  # nothing suggested


def rank(word, hl, gl):
    page = fetch("https://play.google.com/store/search?" + urllib.parse.urlencode(
        {"q": word, "c": "apps", "hl": hl, "gl": gl}))
    ids, names = [], []
    for m in re.finditer(r'href="/store/apps/details\?id=([\w.]+)"', page):
        if m[1] not in ids:
            ids.append(m[1])
            name = re.search(r'class="DdYX5">([^<]+)', page[m.end():m.end() + 6000])
            names.append(html.unescape(name[1]) if name else m[1])
    return {"us": ids.index(APP) + 1 if APP in ids else None,
            "of": len(ids), "top": names[:6]}


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("what", choices=["suggest", "rank"])
    p.add_argument("markets", nargs="*")
    p.add_argument("--words", nargs="+")
    a = p.parse_args()
    table = json.loads((HERE / "keywords.json").read_text("utf8"))[a.what]
    if a.markets:
        table = {m: a.words or table.get(m) or sys.exit(f"{m}: give --words") for m in a.markets}
    jobs = [(m, w) for m, words in table.items() for w in words]
    ask = suggest if a.what == "suggest" else rank

    def one(job):
        hl, gl = job[0].rsplit("-", 1)
        try:
            return ask(job[1], hl, gl)
        except Exception as e:  # one bad answer must not lose the rest
            return f"FAILED {e!r}"

    results = {}
    with ThreadPoolExecutor(4) as pool:
        for (market, word), found in zip(jobs, pool.map(one, jobs)):
            if market not in results:
                print(f"\n## {market}")
            results.setdefault(market, {})[word] = found
            if isinstance(found, dict):
                found = f"us: {found['us'] or 'not listed'} of {found['of']} | " + " ; ".join(found["top"])
            elif isinstance(found, list):
                found = ", ".join(found) or "-"
            print(f"  {word}: {found}")
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / f"{a.what}-{time.strftime('%Y-%m-%d')}.json"
    path.write_text(json.dumps(results, ensure_ascii=False, indent=1), "utf8")
    print(f"\nSaved {path}")


if __name__ == "__main__":
    main()
