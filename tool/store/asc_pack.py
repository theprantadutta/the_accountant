"""Gets the App Store's text and pictures ready for App Store Connect.

    python3 tool/store/asc_pack.py             build/store/asc_pack.json, for asc_listing.js
    python3 tool/store/asc_pack.py pictures    build/store/up*.bin, for asc_pictures.js
                                               (only some: pictures iphone header)
"""
import json
import pathlib
import re
import struct
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
LISTING = ROOT / "docs" / "store_listing"
OUT = ROOT / "build" / "store"
LIMITS = dict(name=30, subtitle=30, keywords=100, promotionalText=170, description=4000, whatsNew=4000)


def words():
    notes = max(LISTING.glob("release_notes_*_ios.txt")).read_text("utf8")
    pack = {}
    for language, ios in json.loads((LISTING / "ios_keywords.json").read_text("utf8")).items():
        store = json.loads((LISTING / f"{language}.json").read_text("utf8"))
        tag = "en-US" if language == "en" else language
        new = re.search(f"<{tag}>\n(.*?)\n</{tag}>", notes, re.S)[1]
        pack[language] = dict(name=store["title"], subtitle=ios["subtitle"], keywords=ios["keywords"],
                              promotionalText=store["short"], description=store["full"], whatsNew=new)
        for field, most in LIMITS.items():
            if len(pack[language][field]) > most:
                sys.exit(f"{language} {field}: {len(pack[language][field])} characters, {most} allowed")
        if re.search("android|google play", str(pack[language]), re.I):
            sys.exit(f"{language} names another store: Apple rejects that")
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "asc_pack.json").write_text(json.dumps(pack, ensure_ascii=False), "utf8")
    print(f"{len(pack)} languages")


def pictures(kinds):
    """Bundles under 10 MB, the most the browser tool hands over in one go:
    the length of the index, the index [[name, size]...], then the files."""
    groups, size = [[]], 0
    for file in sorted((ROOT / "app_store_screenshots").glob("*/**/*.*")):
        locale, *middle, name = file.relative_to(ROOT / "app_store_screenshots").parts
        kind = middle[0] if middle else {"product-page-header.png": "header", "search-results.jpg": "search"}[name]
        if file.name.startswith(".") or kind not in kinds:
            continue
        if groups[-1] and size + file.stat().st_size > 9.4e6:
            groups.append([])
            size = 0
        size += file.stat().st_size
        groups[-1].append((f"{locale}--{kind}--{name}", file.read_bytes()))
    OUT.mkdir(parents=True, exist_ok=True)
    for old in OUT.glob("up*.bin"):
        old.unlink()
    for n, group in enumerate(groups):
        index = json.dumps([[name, len(data)] for name, data in group]).encode()
        (OUT / f"up{n:02}.bin").write_bytes(struct.pack("<I", len(index)) + index + b"".join(d for _, d in group))
    print(f"{sum(map(len, groups))} files in {len(groups)} bundles: build/store/up*.bin")


if __name__ == "__main__":
    pictures(sys.argv[2:] or ["iphone", "ipad", "header", "search"]) if "pictures" in sys.argv else words()
