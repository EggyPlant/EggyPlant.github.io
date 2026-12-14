#!/bin/sh
# Re-render the resume images after replacing assets/docs/MikeyChen_resume.pdf.
# Run from the repo root: sh scripts/render_resume.sh   (macOS: uses sips + Python Pillow)
set -e
TMP="$(mktemp -d)"
sips -s format png -Z 2400 assets/docs/MikeyChen_resume.pdf --out "$TMP/page.png" >/dev/null
python3 - "$TMP/page.png" <<'PY'
import sys
from PIL import Image
im = Image.open(sys.argv[1]).convert("RGBA")
page = Image.new("RGBA", im.size, (255, 255, 255, 255))
page.alpha_composite(im)
page = page.convert("RGB")
full = page.copy(); full.thumbnail((1700, 2400), Image.LANCZOS)
full.save("assets/img/resume-full.jpg", quality=90, optimize=True, progressive=True)
thumb = page.copy(); thumb.thumbnail((500, 700), Image.LANCZOS)
thumb.save("assets/img/resume-thumb.jpg", quality=85, optimize=True)
print("resume-full.jpg", full.size, "| resume-thumb.jpg", thumb.size)
PY
rm -rf "$TMP"
