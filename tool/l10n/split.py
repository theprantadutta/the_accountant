"""Splits the English strings into six parts for a translator.

    python tool/l10n/split.py      writes build/l10n/src/part1.json … part6.json

Keys starting with // describe the key after them. See README.md.
"""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "build" / "l10n" / "src"
OUT.mkdir(parents=True, exist_ok=True)
arb = json.loads((ROOT / "lib/l10n/app_en.arb").read_text("utf8"))
keys = [k for k in arb if k[0] != "@"]
size = -(-len(keys) // 6)
for i in range(6):
    part = {}
    for k in keys[i * size:(i + 1) * size]:
        about = arb.get("@" + k, {}).get("description")
        if about:
            part["//" + k] = about
        part[k] = arb[k]
    (OUT / f"part{i + 1}.json").write_text(json.dumps(part, ensure_ascii=False, indent=0), "utf8")
print(len(keys), "strings in", OUT)
