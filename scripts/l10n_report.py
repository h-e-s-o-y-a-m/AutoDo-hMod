"""Отчёт по строкам: какие ключи с китайским в базовом values отсутствуют в переводах."""
import re, sys
from pathlib import Path
RES = Path(__file__).resolve().parent.parent / "src" / "res"
HAN = re.compile(r'[一-鿿　-〿＀-￯]')
ENTRY = re.compile(r'<string name="([^"]+)"[^>]*>(.*?)</string>|<string name="([^"]+)"[^>]*/>', re.S)
def load(loc):
    p = RES / loc / "strings.xml"
    out = {}
    for m in ENTRY.finditer(p.read_text(encoding="utf-8")):
        out[m.group(1) or m.group(3)] = m.group(2) or ""
    return out
base = load("values")
han = {k: v for k, v in base.items() if HAN.search(v)}
print("базовых с китайским:", len(han))
for loc in ["values-en", "values-ru", "values-es", "values-ar"]:
    t = load(loc)
    missing = [k for k in han if k not in t]
    hanleft = [k for k, v in t.items() if HAN.search(v)]
    print(f"{loc}: нет перевода {len(missing)}, китайский внутри {hanleft}")
    if "-v" in sys.argv: print("   ", missing)
