"""Render the native splash PNGs from assets/splash/splash_logo.svg.

Uses headless Chrome/Edge (no extra Python deps besides Pillow for checks).

  splash_logo.png           768x768  (192dp @4x)  - iOS + Android < 12
  splash_logo_android12.png 1152x1152 (288dp @4x) - Android 12+ icon;
                            mark kept inside the 192dp safe circle.

Run from apps/mobile-app:  python tool/render_splash.py
Then:                      dart run flutter_native_splash:create
"""
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "assets" / "splash" / "splash_logo.svg"
OUT = ROOT / "assets" / "splash"

# Mark's visual centre in the 256-unit source is ~ (134, 136).
TARGETS = [
    # (file, pixels, viewBox) — larger viewBox = more padding around the mark
    ("splash_logo.png", 768, "14 16 240 240"),
    ("splash_logo_android12.png", 1152, "-66 -64 400 400"),
]

BROWSERS = [
    r"C:\Program Files\Google\Chrome\Application\chrome.exe",
    r"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    shutil.which("google-chrome") or "",
    shutil.which("chromium") or "",
]


def browser() -> str:
    for b in BROWSERS:
        if b and Path(b).exists():
            return b
    sys.exit("Chrome/Edge not found")


def main() -> None:
    svg = SRC.read_text(encoding="utf-8")
    svg = re.sub(r"<!--.*?-->", "", svg, flags=re.S).strip()
    exe = browser()
    with tempfile.TemporaryDirectory() as tmp:
        for name, px, vb in TARGETS:
            s = re.sub(r'viewBox="[^"]+"', f'viewBox="{vb}"', svg, count=1)
            s = s.replace("<svg ", f'<svg width="{px}" height="{px}" ', 1)
            html = Path(tmp) / f"{name}.html"
            html.write_text(
                "<!doctype html><html><head><style>"
                "html,body{margin:0;padding:0;background:transparent;overflow:hidden}"
                "svg{display:block}</style></head><body>" + s + "</body></html>",
                encoding="utf-8",
            )
            out = OUT / name
            subprocess.run(
                [
                    exe,
                    "--headless=new",
                    "--disable-gpu",
                    "--hide-scrollbars",
                    "--force-device-scale-factor=1",
                    "--default-background-color=00000000",
                    f"--window-size={px},{px}",
                    f"--user-data-dir={Path(tmp) / 'profile'}",
                    f"--screenshot={out}",
                    html.as_uri(),
                ],
                check=True,
                capture_output=True,
            )
            print(f"wrote {out.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
