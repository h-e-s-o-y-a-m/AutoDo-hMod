"""Заставка: убирает логотип «A» с ic_launcher_top, делает фон с узором прозрачным
(в исходнике он залит полупрозрачным белым и на тёмной теме выглядел серой плашкой)
и рисует иконку hMod поверх.
Исходник — assets/icon/splash_top_original.png, иконка — assets/icon/icon_transparent.png."""
from pathlib import Path
import numpy as np
from PIL import Image
root = Path(__file__).resolve().parent.parent
top = Image.open(root / "assets/icon/splash_top_original.png").convert("RGBA")
w, h = top.size
px = top.load()
for y in range(540, h):
    c = px[360, y]
    for x in range(380, 690):
        px[x, y] = c
# «цвет в прозрачность» относительно белого: узор остаётся бледно-синим, белая заливка уходит
a = np.asarray(top).astype(np.float64) / 255
seen = a[..., :3] * a[..., 3:4] + (1 - a[..., 3:4])
alpha = np.clip(np.max(1 - seen, axis=2, keepdims=True), 0, 1)
rgb = np.where(alpha > 1e-6, (seen - (1 - alpha)) / np.maximum(alpha, 1e-6), 0)
top = Image.fromarray((np.concatenate([np.clip(rgb, 0, 1), alpha], axis=2) * 255 + 0.5).astype(np.uint8), "RGBA")
icon = Image.open(root / "assets/icon/icon_transparent.png").convert("RGBA")
size = 250
icon = icon.resize((size, size), Image.LANCZOS)
top.alpha_composite(icon, ((w - size) // 2, h - size - 12))
top.save(root / "src/res/drawable-xxhdpi/ic_launcher_top.png", optimize=True)
print("ok", top.size)
