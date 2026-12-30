"""Packs the store pictures and texts for the Play Console listing page.

    python tool/store/play_pack.py 6.1.0

Writes build/play_upload/: pack0.bin, pack1.bin ... (each under 10 MB, the most
the browser tool sends at once), listing.json and notes.txt. How they are used
is at the top of play_listing.js.
"""

import json
import os
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SHOTS = ROOT / "play_store_screenshots"
LISTING = ROOT / "docs" / "store_listing"
OUT = ROOT / "build" / "play_upload"
LIMIT = 9_200_000
# Our file name -> what Play Console calls the language.
PLAY = {"en": "en-US", "ms": "ms-MY", "fa": "fa-IR"}


def main(version: str) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    for old in OUT.glob("pack*.bin"):
        old.unlink()

    texts = {
        PLAY.get(f.stem, f.stem): json.loads(f.read_text("utf-8"))
        for f in LISTING.glob("*.json")
        if f.stem != "ios_keywords"
    }
    prefix = "v" + version.replace(".", "")
    # Only used where a language has no icon yet.
    files: list[tuple[str, Path]] = [("icon.png", LISTING / "play-icon-512.png")]
    for folder in sorted(p for p in SHOTS.iterdir() if p.is_dir()):
        locale = PLAY.get(folder.name, folder.name)
        if locale not in texts:
            sys.exit(f"{folder.name} has pictures but no text")
        files.append((f"{prefix}-{locale}-feature.png", folder / "feature-graphic.png"))
        for kind in ("phone", "tablet"):
            shots = sorted((folder / kind).glob("*.jpg"))
            if len(shots) != 8:
                sys.exit(f"{locale} {kind}: {len(shots)} pictures, expected 8")
            files += [(f"{prefix}-{locale}-{kind}-{s.name}", s) for s in shots]

    packs: list[list[tuple[str, Path]]] = [[]]
    size = 0
    for name, path in files:
        n = os.path.getsize(path)
        if size + n > LIMIT:
            packs.append([])
            size = 0
        packs[-1].append((name, path))
        size += n
    for i, pack in enumerate(packs):
        index = json.dumps([[n, os.path.getsize(p)] for n, p in pack]).encode()
        body = b"".join(p.read_bytes() for _, p in pack)
        (OUT / f"pack{i}.bin").write_bytes(struct.pack("<I", len(index)) + index + body)

    (OUT / "listing.json").write_text(json.dumps(texts, ensure_ascii=False), "utf-8")
    notes = (LISTING / f"release_notes_{version}.txt").read_text("utf-8").strip()
    notes = re.sub(r"(</?)(\w+)>", lambda m: f"{m[1]}{PLAY.get(m[2], m[2])}>", notes)
    (OUT / "notes.txt").write_text(notes, "utf-8", newline="\n")
    print(f"{len(files)} pictures in {len(packs)} packs, {len(texts)} languages -> {OUT}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
