"""Делает иконку лаунчера из assets/icon/source.png: чёрный фон снаружи скруглённого квадрата -> прозрачность."""
import sys
from collections import deque
from pathlib import Path
import numpy as np
from PIL import Image, ImageFilter

root = Path(__file__).resolve().parent.parent
src = Image.open(root / "assets/icon/source.png").convert("RGB")
a = np.asarray(src)
lum = a.max(axis=2)
h, w = lum.shape
bg = np.zeros((h, w), bool)
dark = lum <= 24
q = deque()
for y, x in [(0, 0), (0, w - 1), (h - 1, 0), (h - 1, w - 1)]:
    bg[y, x] = True; q.append((y, x))
while q:
    y, x = q.popleft()
    for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        ny, nx = y + dy, x + dx
        if 0 <= ny < h and 0 <= nx < w and not bg[ny, nx] and dark[ny, nx]:
            bg[ny, nx] = True; q.append((ny, nx))
alpha = Image.fromarray(np.where(bg, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2))
alpha = Image.fromarray(np.minimum(np.asarray(alpha), np.where(bg, 0, 255)).astype(np.uint8))
img = src.convert("RGBA"); img.putalpha(alpha)
ys, xs = np.where(~bg)
box = (xs.min(), ys.min(), xs.max() + 1, ys.max() + 1)
img = img.crop(box)
side = max(img.size); pad = round(side * 0.02); canvas = side + 2 * pad
out = Image.new("RGBA", (canvas, canvas), (0, 0, 0, 0))
out.paste(img, (pad + (side - img.width) // 2, pad + (side - img.height) // 2))
out.save(root / "assets/icon/icon_transparent.png")
for folder, px in [("drawable", 264), ("drawable-xxhdpi", 264), ("drawable-xxxhdpi", 352)]:
    d = root / "src/res" / folder; d.mkdir(exist_ok=True)
    out.resize((px, px), Image.LANCZOS).save(d / "ic_launcher.png", optimize=True)
print("bbox", box, "canvas", canvas)
