"""Films the staged app performing each clip of the promo video.

    python tool/screenshots/capture.py build android
    python tool/promo/record.py --device RR8W901JDRL
    python tool/promo/record.py --device RR8W901JDRL --clips add coach

Uses the screenshot build: the real screens over invented data, so nothing of
anyone's is filmed. Recordings land in build/promo/<clip>.mp4. See docs/store_listing/video/README.md.
"""
import argparse
import pathlib
import subprocess
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tool" / "screenshots"))
import capture  # noqa: E402

OUT = ROOT / "build" / "promo"
CLIPS = ["home", "add", "stats", "budgets", "coach", "wallets", "encryption", "dark"]


def film(phone, clip):
    remote = f"/sdcard/promo-{clip}.mp4"
    capture.ask(phone.port, f"/ready?clip={clip}")
    recorder = subprocess.Popen([*phone.adb, "shell", "screenrecord", "--bit-rate", "24M", remote])
    # The recorder takes a moment to begin.
    time.sleep(1.5)
    started = time.time()
    capture.ask(phone.port, f"/play?clip={clip}")
    length = time.time() - started
    time.sleep(.4)
    phone.shell("pkill", "-INT", "screenrecord")
    recorder.wait(20)
    time.sleep(.5)
    subprocess.run([*phone.adb, "pull", remote, OUT / f"{clip}.mp4"], check=True, capture_output=True)
    phone.shell("rm", remote)
    print(f"{clip}: {length:.1f}s", flush=True)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--device", required=True)
    p.add_argument("--clips", nargs="+", default=CLIPS, choices=CLIPS)
    a = p.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    phone = capture.Android(a.device, "phone")
    english = (ROOT / "tool/screenshots/locales/en.json").read_text("utf8")
    try:
        phone.start()
        capture.wait_until_up(phone.port)
        for clip in a.clips:
            # Afresh each time: "add" really adds.
            capture.ask(phone.port, "/seed", english)
            film(phone, clip)
    finally:
        phone.stop()


if __name__ == "__main__":
    main()
