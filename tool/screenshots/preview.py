"""Films and cuts the App Store's app previews, in every language.

    python3 tool/screenshots/preview.py film iphone --device "iPhone 17 Pro" --languages en
    python3 tool/screenshots/preview.py cut iphone ipad --languages en

Needs the staged app of `capture.py build ios`, ffmpeg and Google Chrome.
Recordings go to build/previews/, the finished previews to
app_store_screenshots/<locale>/<kind>/app-preview.mp4.

Apple wants the app itself, filling the picture: no device frame, no scenery,
no prices and no other store's name. Only a line of words is laid over it.
The sound is silence: the promo video's music needs a credit, and a preview has
nowhere to put one. Previews play muted anyway.
"""
import argparse
import json
import pathlib
import signal
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor

import capture
import render

ROOT = capture.ROOT
WORK = ROOT / "build" / "previews"
SIZES = {"iphone": (886, 1920), "ipad": (1200, 1600)}
FADE, FPS = .4, 30
# clip, its caption, where to start in the recording and how long to stay.
SCENES = [
    ("home", "home", .3, 4.2),
    ("add", "add", .3, 7.8),
    ("stats", "stats", .3, 5.2),
    ("budgets", "budgets", .4, 4.4),
    ("coach", "coach", .3, 6.0),
    ("dark", "dark", .3, 4.0),
]
LENGTH = sum(s[3] for s in SCENES) - FADE * (len(SCENES) - 1)
assert 15 <= LENGTH <= 30, LENGTH


def film(kind, device, languages, clips):
    target = capture.Simulator(device, kind)
    try:
        target.start()
        capture.wait_until_up(target.port)
        for language in languages:
            started = time.time()
            text = (capture.HERE / "locales" / f"{language}.json").read_text("utf8")
            folder = WORK / kind / language
            folder.mkdir(parents=True, exist_ok=True)
            for clip in clips:
                # Afresh each time: "add" really adds.
                capture.ask(target.port, "/seed", text)
                capture.ask(target.port, f"/ready?clip={clip}")
                recorder = subprocess.Popen(
                    ["xcrun", "simctl", "io", device, "recordVideo", "--codec=h264",
                     "--force", str(folder / f"{clip}.mov")],
                    stderr=subprocess.PIPE, text=True)
                for line in recorder.stderr:  # it says when it has begun
                    if "Recording started" in line:
                        break
                try:
                    capture.ask(target.port, f"/play?clip={clip}")
                except SystemExit as e:
                    if "nothing to scroll" not in str(e):  # an iPad shows it all at once
                        raise
                finally:
                    time.sleep(.6)
                    recorder.send_signal(signal.SIGINT)
                    recorder.wait(30)
            print(f"{kind} {language}: {len(clips)} clips, {time.time() - started:.0f}s", flush=True)
    finally:
        target.stop()


def caption(kind, language, name):
    """The words over a scene, on a shade that fades up from the foot."""
    width, height = SIZES[kind]
    content = json.loads((capture.HERE / "locales" / f"{language}.json").read_text("utf8"))
    words = content["captions"][name]
    latin, rtl = language in render.LATIN, language in render.RTL
    size = 74 if kind == "iphone" else 82
    page = f"""<!doctype html><meta charset="utf-8">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hind+Siliguri:wght@700&family=Mukta:wght@800&family=Vazirmatn:wght@800&family=Noto+Sans+Thai:wght@800&display=block">
<style>
@font-face {{ font-family: DMS; src: url(../../assets/fonts/DMSans-Bold.ttf); font-weight: 700 900 }}
* {{ margin: 0; box-sizing: border-box }}
html, body {{ width: {width}px; height: {height}px; overflow: hidden; background: transparent }}
#shade {{ position: absolute; inset: auto 0 0; height: {460 if kind == 'iphone' else 420}px;
  background: linear-gradient(rgba(38,20,110,0), rgba(38,20,110,.9) 42%, rgba(30,14,92,.97)) }}
h1 {{ position: absolute; left: 4%; right: 4%; bottom: {76 if kind == 'iphone' else 64}px; text-align: center; color: #fff;
  font: 800 {size}px/{1.06 if latin else 1.28} DMS, "Hind Siliguri", Mukta, Vazirmatn, "Noto Sans Thai", sans-serif;
  letter-spacing: {'-.03em' if latin else '0'} }}
span {{ display: block; white-space: nowrap; width: max-content; margin: 0 auto }}
.accent {{ color: #FFE9A8 }}
</style><div id="shade"></div><h1 dir="{'rtl' if rtl else 'ltr'}"><span>{words['top']}</span><span class="accent">{words['accent']}</span></h1>
<script>document.fonts.ready.then(() => {{
  const wide = Math.max(...[...document.querySelectorAll('span')].map(s => s.offsetWidth));
  if (wide > {width} * .92) document.querySelector('h1').style.fontSize = {size} * {width} * .92 / wide + 'px';
}})</script>"""
    source = capture.HERE / f".caption-{kind}-{language}-{name}.html"
    out = WORK / kind / language / f"{name}.png"
    source.write_text(page, "utf8")
    try:
        subprocess.run([render.CHROME, "--headless=new", "--disable-gpu", "--hide-scrollbars",
                        "--allow-file-access-from-files", "--force-device-scale-factor=1",
                        "--default-background-color=00000000", f"--user-data-dir={WORK}/profile-{kind}-{language}-{name}",
                        f"--window-size={width},{height}", "--virtual-time-budget=8000",
                        f"--screenshot={out}", source.as_uri()], check=True, capture_output=True, timeout=120)
    finally:
        source.unlink()
    return out


def pace(recording):
    """How much faster to play it: amounts with more digits take longer to type."""
    seconds = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0",
                                    str(recording)], check=True, capture_output=True, text=True).stdout)
    return max(1, seconds / 9.5)


def cut(kind, language):
    width, height = SIZES[kind]
    folder = WORK / kind / language
    inputs, graph = [], []
    for i, (clip, words, start, stay) in enumerate(SCENES):
        inputs += ["-i", folder / f"{clip}.mov", "-loop", "1", "-t", str(stay), "-i", caption(kind, language, words)]
        # The simulator records a picture only when something moves: fill in the rest.
        graph.append(
            f"[{2 * i}:v]setpts=(PTS-STARTPTS)/{pace(folder / f'{clip}.mov'):.3f},fps={FPS},tpad=stop_mode=clone:stop_duration=12,trim={start}:{start + stay},setpts=PTS-STARTPTS,"
            f"scale={width}:{height}:force_original_aspect_ratio=increase:flags=lanczos,crop={width}:{height},setsar=1[a{i}];"
            f"[{2 * i + 1}:v]fps={FPS},format=rgba,fade=in:st=0.35:d=0.35:alpha=1[b{i}];"
            f"[a{i}][b{i}]overlay=format=auto,format=yuv420p,settb=1/{FPS}[c{i}]")
    last, at = "c0", SCENES[0][3]
    for i in range(1, len(SCENES)):
        graph.append(f"[{last}][c{i}]xfade=transition=fade:duration={FADE}:offset={at - FADE:.3f}[d{i}]")
        last, at = f"d{i}", at + SCENES[i][3] - FADE
    silence = 2 * len(SCENES)
    content = json.loads((capture.HERE / "locales" / f"{language}.json").read_text("utf8"))
    out = render.folder(kind, content) / "app-preview.mp4"
    out.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", *map(str, inputs), "-f", "lavfi", "-i", "anullsrc=r=48000:cl=stereo",
                    "-filter_complex", ";".join(graph), "-map", f"[{last}]", "-map", f"{silence}:a", "-t", f"{LENGTH:.3f}",
                    # Under 10 MB, the most the browser tool uploads in one go.
                    "-c:v", "libx264", "-pix_fmt", "yuv420p", "-profile:v", "high", "-level", "4.0", "-preset", "medium",
                    "-crf", "19", "-maxrate", "2300k", "-bufsize", "4600k", "-r", str(FPS),
                    "-c:a", "aac", "-b:a", "256k", "-ar", "48000", "-ac", "2", "-movflags", "+faststart", str(out)], check=True)
    print(f"{out.relative_to(ROOT)}: {out.stat().st_size / 1e6:.1f} MB, {LENGTH:.1f}s", flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="command", required=True)
    f = sub.add_parser("film")
    f.add_argument("kind", choices=SIZES)
    f.add_argument("--device", required=True)
    f.add_argument("--languages", nargs="+", required=True)
    f.add_argument("--clips", nargs="+", default=[s[0] for s in SCENES])
    c = sub.add_parser("cut")
    c.add_argument("kinds", nargs="+", choices=SIZES)
    c.add_argument("--languages", nargs="+", required=True)
    a = p.parse_args()
    if a.command == "film":
        film(a.kind, a.device, a.languages, a.clips)
    else:
        with ThreadPoolExecutor(2) as pool:
            list(pool.map(lambda job: cut(*job), [(k, l) for k in a.kinds for l in a.languages]))
