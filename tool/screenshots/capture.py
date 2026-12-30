"""Takes every store screen, in every language, on whatever is connected.

    python tool/screenshots/capture.py build android
    python tool/screenshots/capture.py shoot phone  --device RR8W901JDRL
    python tool/screenshots/capture.py shoot tablet --device R83X309RLNR
    python3 tool/screenshots/capture.py build ios
    python3 tool/screenshots/capture.py shoot iphone --device "iPhone 17 Pro"

Raw captures land in build/screenshots/<kind>/<language>/<scene>.png, which
render.py turns into the store images. See docs/SCREENSHOTS.md.
"""
import argparse
import datetime
import json
import os
import pathlib
import shutil
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
OUT = ROOT / "build" / "screenshots"
ANDROID_ID = "com.pranta.theaccountant.screenshots"
IOS_ID = "com.pranta.theaccountant"
PORT = 8917
LANGUAGES = ["en", "bn", "hi", "de", "fr", "pt", "ms", "fa", "sw", "am",
             "ar", "es", "id", "it", "th"]
# name: (scene, dark)
SCENES = {
    "home": ("home", False),
    "coach": ("coach", False),
    "add": ("add", False),
    "stats": ("stats", False),
    "budgets": ("budgets", False),
    "wallets": ("wallets", False),
    "summary": ("summary", False),
    "activity": ("activity", False),
    "encryption": ("encryption", False),
    "themes": ("themes", False),
    "home_dark": ("home", True),
    "stats_dark": ("stats", True),
}
# A small tablet is drawn at the size of a 10-inch one while it is captured:
# its own 800x1340 is too coarse for the store.
TABLET_SIZE, TABLET_DENSITY = "1600x2560", "400"
FLUTTER = "flutter.bat" if os.name == "nt" else "flutter"


def run(*cmd, **kw):
    return subprocess.run([str(c) for c in cmd], check=True, **kw)


def build(platform):
    env = dict(os.environ, SCREENSHOTS="1")
    common = [
        "-t", "tool/screenshots/app/main.dart",
        # Nowhere: nothing in these pictures may come from a server.
        "--dart-define=API_BASE_URL=http://127.0.0.1:9",
    ]
    if platform == "android":
        run(FLUTTER, "build", "apk", "--profile", "--target-platform",
            "android-arm64", *common, cwd=ROOT, env=env)
        (ROOT / "build" / "screenshots").mkdir(parents=True, exist_ok=True)
        apk = ROOT / "build/app/outputs/flutter-apk/app-profile.apk"
        apk.replace(OUT / "screenshots.apk")
    else:
        run(FLUTTER, "build", "ios", "--simulator", "--debug", *common,
            cwd=ROOT, env=env)
        # Kept aside: any other simulator build would overwrite it.
        OUT.mkdir(parents=True, exist_ok=True)
        shutil.rmtree(OUT / "Runner.app", ignore_errors=True)
        shutil.copytree(ROOT / "build/ios/iphonesimulator/Runner.app",
                        OUT / "Runner.app", symlinks=True)


class Android:
    def __init__(self, serial, kind):
        self.adb = ["adb", "-s", serial]
        self.tablet = kind == "tablet"
        self.port = PORT
        self.banners = None

    def shell(self, *args):
        return run(*self.adb, "shell", *args, capture_output=True, text=True).stdout

    def start(self):
        run(*self.adb, "install", "-r", OUT / "screenshots.apk")
        if self.tablet:
            self.shell("wm", "size", TABLET_SIZE)
            self.shell("wm", "density", TABLET_DENSITY)
            time.sleep(3)
        # No "viewing full screen" bubble over the first picture.
        self.shell("settings", "put", "secure", "immersive_mode_confirmations", "confirmed")
        # No message banner over one either; put back in stop().
        self.banners = self.shell("settings", "get", "global",
                                  "heads_up_notifications_enabled").strip()
        self.shell("settings", "put", "global", "heads_up_notifications_enabled", "0")
        self.shell("input", "keyevent", "KEYCODE_WAKEUP")
        self.shell("am", "force-stop", ANDROID_ID)
        self.shell("am", "start", "-n",
                   f"{ANDROID_ID}/com.pranta.the_accountant.MainActivity")
        # Any free port here, so two devices can be done at once.
        self.port = int(run(*self.adb, "forward", "tcp:0", f"tcp:{PORT}",
                            capture_output=True, text=True).stdout)

    def capture(self, path):
        with open(path, "wb") as f:
            run(*self.adb, "exec-out", "screencap", "-p", stdout=f)

    def stop(self):
        if self.banners is None:
            pass  # start() never got as far as changing it
        elif self.banners in ("", "null"):
            self.shell("settings", "delete", "global", "heads_up_notifications_enabled")
        else:
            self.shell("settings", "put", "global", "heads_up_notifications_enabled",
                       self.banners)
        self.shell("am", "force-stop", ANDROID_ID)
        subprocess.run([*self.adb, "forward", "--remove", f"tcp:{self.port}"],
                       capture_output=True)
        if self.tablet:
            self.shell("wm", "size", "reset")
            self.shell("wm", "density", "reset")


class Simulator:
    """An iPhone or iPad simulator. It shares this Mac's own network."""

    def __init__(self, name, kind):
        self.name = name
        # They share this Mac's network, so an iPad listens beside an iPhone.
        self.port = PORT + (kind == "ipad")

    def simctl(self, *args):
        return run("xcrun", "simctl", *args, capture_output=True)

    def start(self):
        subprocess.run(["xcrun", "simctl", "boot", self.name], capture_output=True)
        self.simctl("bootstatus", self.name, "-b")
        # The app believes it is 10:41 on the 22nd: a month lived in, a morning.
        now = datetime.datetime.now()
        staged = now.replace(day=22, hour=10, minute=41, second=0)
        shim = OUT / "clock.dylib"
        run("xcrun", "--sdk", "iphonesimulator", "clang", "-dynamiclib",
            "-target", "arm64-apple-ios15.0-simulator", HERE / "clock.c", "-o", shim)
        self.simctl("install", self.name, str(OUT / "Runner.app"))
        subprocess.run(["xcrun", "simctl", "terminate", self.name, IOS_ID],
                       capture_output=True)
        run("xcrun", "simctl", "launch", self.name, IOS_ID, capture_output=True,
            env=dict(os.environ, SIMCTL_CHILD_DYLD_INSERT_LIBRARIES=str(shim),
                     SIMCTL_CHILD_SCREENSHOTS_CLOCK_SHIFT=str(int((staged - now).total_seconds()))))
        self.simctl("status_bar", self.name, "override",
                    "--batteryState", "discharging", "--batteryLevel", "100",
                    "--wifiBars", "3", "--cellularBars", "4",
                    "--operatorName", "")
        # A whole date, not only the hour: an iPad shows the day as well. By
        # itself and last, or the iPad shows another year's weekday.
        self.simctl("status_bar", self.name, "override", "--time",
                    staged.astimezone().isoformat(timespec="milliseconds"))

    def capture(self, path):
        self.simctl("io", self.name, "screenshot", "--type=png", str(path))

    def stop(self):
        subprocess.run(["xcrun", "simctl", "terminate", self.name, IOS_ID],
                       capture_output=True)
        self.simctl("status_bar", self.name, "clear")


def ask(port, path, body=None, timeout=120):
    data = None if body is None else body.encode("utf8")
    url = f"http://127.0.0.1:{port}{path}"
    try:
        with urllib.request.urlopen(urllib.request.Request(url, data=data), timeout=timeout) as r:
            return r.read()
    except urllib.error.HTTPError as e:
        sys.exit(f"{path}: {e.read().decode('utf8', 'replace')[:3000]}")


def wait_until_up(port):
    for _ in range(60):
        try:
            urllib.request.urlopen(f"http://127.0.0.1:{port}/", timeout=2).read()
            return
        except (urllib.error.URLError, ConnectionError, TimeoutError, OSError):
            time.sleep(1)
    sys.exit("The app did not come up. Is the screenshot build installed?")


def shoot(kind, device, languages, scenes):
    target = (Android if kind in ("phone", "tablet") else Simulator)(device, kind)
    try:
        target.start()
        wait_until_up(target.port)
        for language in languages:
            started = time.time()
            text = (HERE / "locales" / f"{language}.json").read_text("utf8")
            json.loads(text)
            ask(target.port, "/seed", text)
            folder = OUT / kind / language
            folder.mkdir(parents=True, exist_ok=True)
            for name in scenes:
                scene, dark = SCENES[name]
                cards = ask(target.port, "/show?" + urllib.parse.urlencode({"scene": scene, "dark": int(dark)}))
                (folder / f"{name}.json").write_bytes(cards)
                target.capture(folder / f"{name}.png")
            print(f"{kind} {language}: {len(scenes)} screens, {time.time() - started:.0f}s", flush=True)
    finally:
        target.stop()


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="command", required=True)
    b = sub.add_parser("build")
    b.add_argument("platform", choices=["android", "ios"])
    s = sub.add_parser("shoot")
    s.add_argument("kind", choices=["phone", "tablet", "iphone", "ipad"])
    s.add_argument("--device", required=True)
    s.add_argument("--languages", nargs="+", default=LANGUAGES, choices=LANGUAGES)
    s.add_argument("--scenes", nargs="+", default=list(SCENES), choices=list(SCENES))
    a = p.parse_args()
    if a.command == "build":
        build(a.platform)
    else:
        shoot(a.kind, a.device, a.languages, a.scenes)
