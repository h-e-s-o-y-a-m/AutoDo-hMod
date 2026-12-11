"""Небольшие утилиты для точечных правок smali. Каждая правка падает, если якорь не найден
или найден не один раз, чтобы правки не применялись молча не туда."""
import sys


def read(p):
    return open(p, encoding="utf-8").read()


def write(p, s):
    open(p, "w", encoding="utf-8").write(s)


def replace_once(p, old, new):
    s = read(p)
    n = s.count(old)
    if n != 1:
        sys.exit(f"{p}: anchor found {n} times:\n{old}")
    write(p, s.replace(old, new))


def insert_at_method_start(p, method_sig, code):
    """Вставляет code перед первой инструкцией метода (после .locals, .param и .annotation)."""
    lines = read(p).split("\n")
    starts = [i for i, l in enumerate(lines) if l.startswith(".method ") and l.endswith(method_sig)]
    if len(starts) != 1:
        sys.exit(f"{p}: method {method_sig} found {len(starts)} times")
    i = starts[0] + 1
    block = None  # внутри .param/.annotation блока
    while i < len(lines):
        t = lines[i].strip()
        if block:
            if t == block:
                block = None
        elif t.startswith(".annotation"):
            block = ".end annotation"
        elif t.startswith(".param"):
            # однострочный .param без тела закрывается следующим .end param только если он есть
            nxt = lines[i + 1].strip() if i + 1 < len(lines) else ""
            if nxt.startswith(".annotation") or nxt == ".end param":
                block = ".end param"
        elif t and not t.startswith((".locals", ".registers")):
            break
        i += 1
    lines[i:i] = code.rstrip("\n").split("\n") + [""]
    write(p, "\n".join(lines))
