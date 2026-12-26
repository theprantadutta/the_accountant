"""Draws the app's icons from the one mark, so they always match the splash.

    python tool/draw_icons.py && dart run flutter_launcher_icons

The shapes are those of android/.../drawable/splash_mark.xml, on its 92-unit
square. Needs Pillow.
"""

from pathlib import Path

from PIL import Image, ImageChops, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
LAUNCHER = ROOT / "assets/launcher"
RES = ROOT / "android/app/src/main/res"

TOP, BOTTOM = (0xA8, 0x8C, 0xFF), (0x51, 0x31, 0xC3)
FLAP, WHITE = (0xDE, 0xD2, 0xFF), (0xFF, 0xFF, 0xFF)
CENTRE = (46.0, 44.5)  # the middle of the wallet itself
SS = 4  # drawn this much larger, then reduced


def curve(a, b, c, steps=40):
    return [
        tuple((1 - t) ** 2 * p + 2 * (1 - t) * t * q + t * t * r
              for p, q, r in zip(a, b, c))
        for t in (i / steps for i in range(steps + 1))
    ]


# Its ends stop short by their round caps, which the wallet then covers.
FLAP_LINE = [(22.1, 40.9), *curve((42, 21), (45, 18), (48, 22)), (60.1, 36.7)]
WALLET_LINE = [
    (68, 45), *curve((68, 43), (68, 38), (62, 38)),
    *curve((27, 38), (20, 38), (20, 45)), *curve((20, 63), (20, 70), (27, 70)),
    *curve((62, 70), (68, 70), (68, 64)), (68, 60),
]


def masks(size, scale):
    """The flap, the wallet with its clasp, and the clasp's hole."""
    n = size * SS
    k = scale * SS

    def at(p):
        return ((p[0] - CENTRE[0]) * k + n / 2, (p[1] - CENTRE[1]) * k + n / 2)

    def stroke(points, width=6):
        m = Image.new("L", (n, n))
        d = ImageDraw.Draw(m)
        r = width * k / 2
        for a, b in zip(points, points[1:]):
            (ax, ay), (bx, by) = at(a), at(b)
            count = max(1, int(max(abs(ax - bx), abs(ay - by)) / 2))
            for i in range(count + 1):
                x, y = ax + (bx - ax) * i / count, ay + (by - ay) * i / count
                d.ellipse((x - r, y - r, x + r, y + r), fill=255)
        return m

    flap, wallet = stroke(FLAP_LINE), stroke(WALLET_LINE)
    ImageDraw.Draw(wallet).rounded_rectangle(
        (*at((50, 46)), *at((74, 62))), radius=8 * k, fill=255)
    hole = Image.new("L", (n, n))
    ImageDraw.Draw(hole).ellipse((*at((55, 51)), *at((61, 57))), fill=255)
    small = [m.resize((size, size), Image.LANCZOS) for m in (flap, wallet, hole)]
    return small


def cut(mask, hole):
    return ImageChops.subtract(mask, hole)


def glyph(size, scale, flap_colour=FLAP):
    flap, wallet, hole = masks(size, scale)
    out = Image.new("RGBA", (size, size))
    for colour, mask in ((flap_colour, flap), (WHITE, cut(wallet, hole))):
        layer = Image.new("RGBA", (size, size), (*colour, 0))
        layer.putalpha(mask)
        out = Image.alpha_composite(out, layer)
    return out


def flat(size, scale, flap_alpha=1.0):
    """White with the clasp's hole cut out, for icons the system colours."""
    flap, wallet, hole = masks(size, scale)
    flap = flap.point(lambda v: int(v * flap_alpha))
    out = Image.new("RGBA", (size, size), (*WHITE, 0))
    out.putalpha(cut(ImageChops.lighter(flap, wallet), hole))
    return out


def ground(size):
    # Corner to corner, a little steeper than 45 degrees, as on the splash.
    out = Image.new("RGB", (size, size))
    px = out.load()
    for y in range(size):
        for x in range(size):
            t = min(1.0, (x * 0.4 + y * 0.8) / (size * 1.2))
            px[x, y] = tuple(round(a + (b - a) * t) for a, b in zip(TOP, BOTTOM))
    return out.convert("RGBA")


def tile(size, radius=0.0):
    out = Image.alpha_composite(ground(size), glyph(size, size / 92))
    if radius:
        m = Image.new("L", (size * SS, size * SS))
        ImageDraw.Draw(m).rounded_rectangle(
            (0, 0, size * SS - 1, size * SS - 1), radius=radius * size * SS,
            fill=255)
        out.putalpha(m.resize((size, size), Image.LANCZOS))
    return out


def recolour_shortcuts():
    """Orange on cream becomes the accent on its tint, edges and all."""
    ink, paper = (0x67, 0x44, 0xDF), (0xEC, 0xE8, 0xFB)
    for path in RES.glob("drawable-*/ic_shortcut_*.png"):
        im = Image.open(path).convert("RGBA")
        solid = [p for p in im.getdata() if p[3] == 255]
        if min(p[2] for p in solid) > 100:
            continue  # done already
        lo, hi = min(p[1] for p in solid), max(p[1] for p in solid)
        im.putdata([
            (*(round(a + (b - a) * min(1, max(0, (p[1] - lo) / (hi - lo))))
               for a, b in zip(ink, paper)), p[3])
            for p in im.getdata()
        ])
        im.save(path, optimize=True)


if __name__ == "__main__":
    tile(1024, .27).save(LAUNCHER / "app-icon-1024.png", optimize=True)
    tile(1024).convert("RGB").save(
        LAUNCHER / "app-icon-square-1024.png", optimize=True)
    tile(512).convert("RGB").save(LAUNCHER / "play-store-512.png", optimize=True)
    # Adaptive layers: the launcher shows the middle two thirds of them.
    ground(432).convert("RGB").save(
        LAUNCHER / "android-adaptive-background-432.png", optimize=True)
    glyph(432, 3.1).save(
        LAUNCHER / "android-adaptive-foreground-432.png", optimize=True)
    flat(432, 3.1, .7).save(
        LAUNCHER / "android-monochrome-432.png", optimize=True)
    for name, size in (("mdpi", 24), ("hdpi", 36), ("xhdpi", 48),
                       ("xxhdpi", 72), ("xxxhdpi", 96)):
        flat(size, size / 24 * 22 / 58).save(
            RES / f"drawable-{name}/ic_stat_notify.png", optimize=True)
    recolour_shortcuts()
