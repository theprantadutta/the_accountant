"""Turns raw captures into the store images.

    python tool/screenshots/render.py phone tablet feature
    python3 tool/screenshots/render.py iphone ipad header search

Reads build/screenshots/<kind>/<language>/ (see capture.py) and writes
  play_store_screenshots/<locale>/phone|tablet/01-overview.jpg ...
  play_store_screenshots/<locale>/feature-graphic.png
  app_store_screenshots/<locale>/iphone|ipad/01-overview.jpg ...
  app_store_screenshots/<locale>/product-page-header.png, search-results.jpg
and the plain English captures the README shows, in screenshots/ and so on.
Needs Pillow and Google Chrome, and the internet once, for the fonts.
"""
import argparse
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

from PIL import Image

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
RAW = ROOT / "build" / "screenshots"
LATIN = {"en", "de", "fr", "pt", "ms", "sw", "es", "id", "it"}
RTL = {"fa", "ar"}
CHROME = next((c for c in [
    os.environ.get("CHROME"),
    r"C:\Program Files\Google\Chrome\Application\chrome.exe",
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    shutil.which("google-chrome"), shutil.which("chromium"),
] if c and os.path.exists(c)), None)

# number-name: caption, capture, look, sun (fraction of the picture),
# [(card to lift out, zoom, dx, dy)]
PAGES = [
    ("01-overview", "home", "home", "violet", (.84, .36), [("_NetWorthCard", 1.17, 0, 0)]),
    ("02-ai-coach", "coach", "coach", "light", (.14, .37), []),
    ("03-add", "add", "add", "dusk", (.86, .37), []),
    ("04-stats", "stats", "stats", "light", (.16, .37), [("_PieCard", 1.13, 0, 1.6)]),
    ("05-budgets", "budgets", "budgets", "violet", (.85, .37), [("_BudgetSummary", 1.15, 0, 0)]),
    ("06-accounts", "wallets", "wallets", "light", (.15, .37), [("_FeaturedWalletCard", 1.15, 0, 0)]),
    ("07-encrypted", "encryption", "encryption", "dusk", (.86, .37), [("_PointsCard2", 1.12, 0, 0)]),
    ("08-day-and-night", "dark", "home_dark", "night", (.84, .33), [("_NetWorthCard", 1.17, 0, 0)]),
]
# Size, then everything in hundredths of the width: headline, line below,
# where the words start; the device's width, top, bezel and corner. `lift` is
# how far cards stand out: less on a tablet, where they would cover the rail.
KINDS = {
    "phone": dict(size=(1080, 1920), head=12.4, sub=4.3, text=6.6, device=74, top=55, bezel=1.5, radius=9, land=.42, density=2.8125, lift=1),
    "tablet": dict(size=(1440, 2560), head=10.6, sub=3.5, text=7.6, device=84, top=49, bezel=2, radius=5, land=.42, density=2.5, lift=.5),
    "iphone": dict(size=(1206, 2622), head=12.4, sub=4.4, text=9.5, device=82, top=62, bezel=1.5, radius=13, land=.40, density=3, lift=1),
    "ipad": dict(size=(2064, 2752), head=9.6, sub=3.2, text=6, device=80, top=41, bezel=2, radius=4.4, land=.42, density=2, lift=.5),
}
RAW_FOLDERS = {"phone": "screenshots", "tablet": "tablet_screenshots",
               "iphone": "ios_screenshots", "ipad": "ipad_screenshots"}
# The plain captures kept in the repo, English only.
KEPT = ["home", "coach", "summary", "stats", "activity", "wallets", "budgets",
        "add", "themes", "encryption", "home_dark"]


def photograph(shot, target):
    page = (HERE / "page.html").read_text("utf8").replace(
        "/*SHOT*/null", json.dumps(shot, ensure_ascii=False))
    # Beside page.html, so its font paths hold.
    with tempfile.NamedTemporaryFile("w", suffix=".html", dir=HERE, delete=False, encoding="utf8") as f:
        f.write(page)
    png = pathlib.Path(tempfile.mkdtemp()) / "shot.png"
    try:
        subprocess.run([
            CHROME, "--headless=new", "--disable-gpu", "--hide-scrollbars",
            "--allow-file-access-from-files", "--force-device-scale-factor=1",
            f"--user-data-dir={png.parent / 'profile'}",
            f"--window-size={shot['width']},{shot['height']}",
            "--virtual-time-budget=12000", f"--screenshot={png}",
            pathlib.Path(f.name).as_uri(),
        ], check=True, capture_output=True, timeout=120)
        target.parent.mkdir(parents=True, exist_ok=True)
        # The stores refuse transparency.
        picture = Image.open(png).convert("RGB").crop((0, 0, shot["width"], shot["height"]))
        if target.suffix == ".jpg":
            picture.save(target, quality=91, subsampling=0, optimize=True, progressive=True)
        else:
            picture.save(target, optimize=True)
    finally:
        os.unlink(f.name)
        shutil.rmtree(png.parent, ignore_errors=True)


def folder(kind, content):
    store = "app_store_screenshots" if kind in ("iphone", "ipad") else "play_store_screenshots"
    return ROOT / store / content["play"] / kind


def pages(kind, language):
    content = json.loads((HERE / "locales" / f"{language}.json").read_text("utf8"))
    k = KINDS[kind]
    for index, (name, caption, capture, look, sun, lifted) in enumerate(PAGES):
        raw = RAW / kind / language / f"{capture}.png"
        cards = json.loads(raw.with_suffix(".json").read_text("utf8"))
        width = Image.open(raw).width
        yield dict(
            width=k["size"][0], height=k["size"][1], index=index, look=look,
            sun=sun, land=k["land"], latin=language in LATIN,
            dir="rtl" if language in RTL else "ltr",
            textTop=k["text"], headSize=k["head"], subSize=k["sub"],
            **content["captions"][caption],
            devices=[dict(
                image=raw.as_uri(), imageWidth=width, width=k["device"],
                x=(100 - k["device"]) / 2, y=k["top"], bezel=k["bezel"], radius=k["radius"],
                pops=[dict(rect=cards[c], zoom=1 + (z - 1) * k["lift"], dx=dx, dy=dy, radius=24 * k["density"])
                      for c, z, dx, dy in lifted if c in cards],
            )],
        ), folder(kind, content) / f"{name}.jpg"


def feature(language):
    content = json.loads((HERE / "locales" / f"{language}.json").read_text("utf8"))
    raw = RAW / "phone" / language
    rtl = language in RTL
    # Words where reading starts, phones where it ends.
    side = (lambda x, width: 100 - x - width) if rtl else (lambda x, width: x)
    tilt = -1 if rtl else 1
    return dict(
        width=1024, height=500, index=2, look="violet", snow=False, sun=(.4 if rtl else .6, .2), land=.36,
        latin=language in LATIN, dir="rtl" if rtl else "ltr",
        headSize=8.2, subSize=2.35, wordsWidth=48,
        wordsStyle="top:0;bottom:0;inset-inline:5.5% auto;width:50%;padding:0;text-align:start;display:flex;flex-direction:column;justify-content:center;align-items:flex-start",
        icon=(ROOT / "assets/launcher/app-icon-1024.png").as_uri(),
        **content["feature"],
        devices=[
            dict(image=(raw / "home_dark.png").as_uri(), imageWidth=1080, width=22, x=side(75.5, 22), y=8, bezel=.5, radius=2.8, turn=9 * tilt),
            dict(image=(raw / "home.png").as_uri(), imageWidth=1080, width=23.5, x=side(58, 23.5), y=4, bezel=.5, radius=2.9, turn=-5 * tilt),
        ],
    ), ROOT / "play_store_screenshots" / content["play"] / "feature-graphic.png"


def creative(kind, language):
    """Apple's product page header (21:9) and search results picture (3:2).

    Everything that matters stays in the safe area of Apple's templates, the
    middle: the rest is cropped differently on every device.
    """
    content = json.loads((HERE / "locales" / f"{language}.json").read_text("utf8"))
    raw = RAW / "iphone" / language
    header = kind == "header"
    width, height = (3840, 1646) if header else (3840, 2560)
    u = width / 100
    # Safe area: x, y, width, height.
    x, y, w, h = (1097, 493, 1646, 661) if header else (836, 765, 2168, 1030)
    phone = lambda name, wide, left, top, turn: dict(
        image=(raw / f"{name}.png").as_uri(), imageWidth=1206, width=wide, x=left, y=top,
        bezel=.02 * wide, radius=.15 * wide, turn=turn)
    if header:
        devices = [phone("stats", 15, 8, 9, -8), phone("home", 15, 77, 9, 8)]
    else:
        devices = [phone("stats", 19, 21.5, 39, -7), phone("budgets", 19, 59.5, 39, 7), phone("home", 22, 39, 36.5, 0)]
    return dict(
        width=width, height=height, index=2, look="violet", snow=False,
        sun=(.655, .2) if header else (.8, .15), sunSize=3.4 if header else 4.6, land=.5 if header else .4,
        latin=language in LATIN, dir="rtl" if language in RTL else "ltr",
        headSize=5.4 if header else 6.4, subSize=1, wordsWidth=w / u,
        wordsStyle=f"left:{x}px;right:auto;width:{w}px;top:{y}px;height:{h}px;padding:0;display:flex;"
                   f"flex-direction:column;align-items:center;justify-content:{'center' if header else 'flex-start'}",
        icon=(ROOT / "assets/launcher/app-icon-1024.png").as_uri() if header else None, iconSize=3.6,
        top=content["feature"]["top"], accent=content["feature"]["accent"], sub="",
        devices=devices,
    ), folder("iphone", content).parent / ("product-page-header.png" if header else "search-results.jpg")


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("kinds", nargs="+", choices=[*KINDS, "feature", "header", "search"])
    p.add_argument("--languages", nargs="+")
    a = p.parse_args()
    if not CHROME:
        sys.exit("Google Chrome was not found; set CHROME to its path.")
    languages = a.languages or sorted(f.stem for f in (HERE / "locales").glob("*.json"))
    jobs = []
    for kind in a.kinds:
        for language in languages:
            jobs += ([feature(language)] if kind == "feature" else
                     [creative(kind, language)] if kind in ("header", "search") else
                     list(pages(kind, language)))
        if kind in KINDS and "en" in languages:
            kept = ROOT / RAW_FOLDERS[kind]
            kept.mkdir(exist_ok=True)
            for old in kept.glob("*.png"):
                old.unlink()
            for i, name in enumerate(KEPT, 1):
                Image.open(RAW / kind / "en" / f"{name}.png").convert("RGB").save(
                    kept / f"{i:02}_{name}.png", optimize=True)
    with ThreadPoolExecutor(4) as pool:
        for done, _ in enumerate(pool.map(lambda j: photograph(*j), jobs), 1):
            if done % 20 == 0 or done == len(jobs):
                print(f"{done}/{len(jobs)}", flush=True)


if __name__ == "__main__":
    main()
