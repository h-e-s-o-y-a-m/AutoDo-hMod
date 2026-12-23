"""Картинки для README: шапка с тремя экранами, галерея и иконка в docs/screenshots.
Вход — папка со скриншотами 1280x2800 (adb exec-out screencap -p), имена файлов — в SHOTS и HERO.
Запуск: python3 scripts/make_screenshots.py <папка>. Нужны Pillow и numpy."""
import sys
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

root = Path(__file__).resolve().parent.parent
raw = Path(sys.argv[1])
out = root / "docs/screenshots"
out.mkdir(parents=True, exist_ok=True)

STATUS_BAR = 135  # высота строки состояния, обрезается
HERO = ["main_dark", "car_dark", "settings_dark"]
SHOTS = ["car_light", "main_light", "theme", "help"]


def screen(name, width):
    im = Image.open(raw / f"{name}.png").convert("RGB")
    im = im.crop((0, STATUS_BAR, im.width, im.height))
    return im.resize((width, round(im.height * width / im.width)), Image.LANCZOS)


def rounded(size, r):
    m = Image.new("L", (size[0] * 4, size[1] * 4), 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, size[0] * 4 - 1, size[1] * 4 - 1), r * 4, fill=255)
    return m.resize(size, Image.LANCZOS)


def phone(name, width):
    """Экран в рамке телефона."""
    s, b = screen(name, width), max(8, width // 42)
    w, h, r = s.width + 2 * b, s.height + 2 * b, width // 9
    p = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    p.paste((74, 128, 220, 255), (0, 0), rounded((w, h), r + b))
    p.paste((6, 9, 18, 255), (2, 2), rounded((w - 4, h - 4), r + b - 2))
    p.paste(s, (b, b), rounded(s.size, r))
    return p


def glow(img, draw, blur):
    """Рисует светящийся слой: размытое свечение и чёткая линия поверх."""
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    draw(ImageDraw.Draw(layer))
    for k in (blur * 4, blur):
        img.alpha_composite(layer.filter(ImageFilter.GaussianBlur(k)))
    img.alpha_composite(layer.filter(ImageFilter.GaussianBlur(1)))


def hero():
    W, H = 2000, 1240
    y = np.linspace(0, 1, H)[:, None]
    x = np.linspace(-1, 1, W)[None, :]
    light = np.exp(-((x / 0.75) ** 2 + ((y - 0.42) / 0.42) ** 2))
    a = np.stack([4 + 6 * light + 0 * y, 9 + 52 * light, 26 + 128 * light], axis=2)
    a += np.random.default_rng(1).uniform(-1.5, 1.5, (H, W, 1))  # без полос на градиенте
    img = Image.fromarray(a.clip(0, 255).astype("uint8")).convert("RGBA")
    hor = 700

    def road(d):
        for dx, c in ((-1500, (40, 120, 255, 150)), (1500, (40, 120, 255, 150))):
            d.line((W / 2 + dx * .04, hor, W / 2 + dx, H + 60), fill=c, width=5)

    def arcs(d):
        d.arc((-240, 170, W + 240, 1010), 188, 262, fill=(40, 140, 255, 230), width=6)
        d.arc((-240, 170, W + 240, 1010), 8, 82, fill=(20, 220, 255, 230), width=6)

    glow(img, road, 8)
    glow(img, arcs, 8)
    left, mid, right = phone(HERO[0], 440), phone(HERO[1], 500), phone(HERO[2], 440)
    for p, cx in ((left, 385), (right, W - 385), (mid, W // 2)):
        pos = (cx - p.width // 2, (H - p.height) // 2)
        sh = Image.new("RGBA", img.size, (0, 0, 0, 0))
        sh.paste((0, 0, 0, 190), (pos[0], pos[1] + 18), p.getchannel("A"))
        img.alpha_composite(sh.filter(ImageFilter.GaussianBlur(28)))
        img.alpha_composite(p, pos)
    img.putalpha(rounded(img.size, 48))
    img.save(out / "hero.webp", quality=90, method=6)


hero()
for n in SHOTS:
    s = screen(n, 640).convert("RGBA")
    s.putalpha(rounded(s.size, 36))
    s.save(out / f"{n}.webp", quality=88, method=6)
Image.open(root / "assets/icon/icon_transparent.png").resize((256, 256), Image.LANCZOS).save(out / "icon.png", optimize=True)
