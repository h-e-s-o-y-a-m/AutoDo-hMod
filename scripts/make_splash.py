"""Заставка: убирает логотип «A» с ic_launcher_top и рисует иконку hMod на его месте.
Исходник — assets/icon/splash_top_original.png, иконка — assets/icon/icon_transparent.png."""
from pathlib import Path
from PIL import Image
root = Path(__file__).resolve().parent.parent
top = Image.open(root / "assets/icon/splash_top_original.png").convert("RGBA")
w, h = top.size
px = top.load()
for y in range(540, h):
    c = px[360, y]
    for x in range(380, 690):
        px[x, y] = c
icon = Image.open(root / "assets/icon/icon_transparent.png").convert("RGBA")
size = 250
icon = icon.resize((size, size), Image.LANCZOS)
top.alpha_composite(icon, ((w - size) // 2, h - size - 12))
top.save(root / "src/res/drawable-xxhdpi/ic_launcher_top.png", optimize=True)
print("ok", top.size)
