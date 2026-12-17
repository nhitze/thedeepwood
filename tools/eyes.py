#!/usr/bin/env python3
"""Turn a recorded Godot frame into something readable as text.

Usage:
    python3 tools/eyes.py <frame.png> [cols]

Pairs with Godot's Movie Maker mode:

    godot --path . --write-movie /tmp/frames/f.png --quit-after 200
    python3 tools/eyes.py /tmp/frames/f00000150.png

Prints a coarse ASCII map for layout, then every coloured blob with its pixel
bbox, so positions can be compared numerically. Pure stdlib, no dependencies.
"""

import struct
import sys
import zlib
from collections import deque

SYMBOLS = {"@": "player", "*": "crystal", "!": "bomb", "T": "ui-text"}
PRIORITY = "@*!T"


def read_png(path):
    """Decode a non-interlaced 8-bit PNG into (w, h, bpp, pixels)."""
    data = open(path, "rb").read()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise SystemExit(f"not a png: {path}")

    pos, idat = 8, b""
    width = height = depth = color_type = None
    while pos < len(data):
        (length,) = struct.unpack(">I", data[pos : pos + 4])
        ctype = data[pos + 4 : pos + 8]
        chunk = data[pos + 8 : pos + 8 + length]
        pos += 12 + length
        if ctype == b"IHDR":
            width, height, depth, color_type, _, _, interlace = struct.unpack(">IIBBBBB", chunk)
            if depth != 8 or interlace != 0:
                raise SystemExit(f"unsupported png (depth={depth}, interlace={interlace})")
        elif ctype == b"IDAT":
            idat += chunk
        elif ctype == b"IEND":
            break

    raw = zlib.decompress(idat)
    bpp = {0: 1, 2: 3, 4: 2, 6: 4}[color_type]
    stride = width * bpp
    out = bytearray()
    prev = bytearray(stride)
    p = 0
    for _ in range(height):
        filt = raw[p]
        p += 1
        line = bytearray(raw[p : p + stride])
        p += stride
        if filt == 1:
            for i in range(bpp, stride):
                line[i] = (line[i] + line[i - bpp]) & 255
        elif filt == 2:
            for i in range(stride):
                line[i] = (line[i] + prev[i]) & 255
        elif filt == 3:
            for i in range(stride):
                left = line[i - bpp] if i >= bpp else 0
                line[i] = (line[i] + ((left + prev[i]) >> 1)) & 255
        elif filt == 4:
            for i in range(stride):
                left = line[i - bpp] if i >= bpp else 0
                up_left = prev[i - bpp] if i >= bpp else 0
                up = prev[i]
                pa, pb, pc = abs(up - up_left), abs(left - up_left), abs(left + up - 2 * up_left)
                pred = left if (pa <= pb and pa <= pc) else (up if pb <= pc else up_left)
                line[i] = (line[i] + pred) & 255
        out += line
        prev = line
    return width, height, bpp, out


def classify(r, g, b):
    if g > 0.6 and g > r * 1.35 and b > r * 1.15:
        return "@"  # teal player
    if r > 0.72 and g > 0.55 and b < 0.62 and r > b * 1.35:
        return "*"  # gold crystal
    if r > 0.6 and g < 0.5 and b < 0.65 and r > g * 1.6:
        return "!"  # pink/red bomb
    if r > 0.62 and g > 0.62 and b > 0.62:
        return "T"  # bright UI text / highlight
    return " "


def blobs(points, step):
    """Group sampled pixels into connected components (8-neighbourhood)."""
    remaining = set(points)
    found = []
    neighbours = [(step, 0), (-step, 0), (0, step), (0, -step),
                  (step, step), (step, -step), (-step, step), (-step, -step)]
    while remaining:
        start = remaining.pop()
        queue, group = deque([start]), [start]
        while queue:
            x, y = queue.popleft()
            for dx, dy in neighbours:
                nxt = (x + dx, y + dy)
                if nxt in remaining:
                    remaining.remove(nxt)
                    queue.append(nxt)
                    group.append(nxt)
        found.append(group)
    return found


def main():
    if len(sys.argv) < 2:
        raise SystemExit("usage: eyes.py <frame.png> [cols]")
    path = sys.argv[1]
    cols = int(sys.argv[2]) if len(sys.argv) > 2 else 76

    width, height, bpp, px = read_png(path)
    step = 2

    # One pass: sample pixel colours and remember where each class sits.
    points = {s: [] for s in SYMBOLS}
    for y in range(0, height, step):
        row = y * width * bpp
        for x in range(0, width, step):
            o = row + x * bpp
            sym = classify(px[o] / 255, px[o + 1] / 255, px[o + 2] / 255)
            if sym in points:
                points[sym].append((x, y))

    # ASCII map: a cell shows the most interesting symbol inside it.
    rows = max(1, round(cols * (height / width) * 0.5))
    cw, ch = width / cols, height / rows
    cell = {}
    for sym in PRIORITY:
        for x, y in points[sym]:
            cell[(int(x / cw), int(y / ch))] = sym

    print(f"{path}  {width}x{height}  grid {cols}x{rows} (1 col = {cw:.0f}px)")
    print("+" + "-" * cols + "+")
    for ry in range(rows):
        print("|" + "".join(cell.get((cx, ry), " ") for cx in range(cols)) + "|")
    print("+" + "-" * cols + "+")

    for sym in PRIORITY:
        groups = [g for g in blobs(points[sym], step) if len(g) >= 3]
        groups.sort(key=lambda g: (min(p[1] for p in g), min(p[0] for p in g)))
        print(f"{sym} {SYMBOLS[sym]}: {len(groups)} blob(s), {len(points[sym])} px total")
        for g in groups:
            xs = [p[0] for p in g]
            ys = [p[1] for p in g]
            print(
                f"   px={len(g):5d} centre=({(min(xs) + max(xs)) // 2:4d},{(min(ys) + max(ys)) // 2:4d}) "
                f"bbox=({min(xs):4d},{min(ys):3d})-({max(xs):4d},{max(ys):3d})"
            )


if __name__ == "__main__":
    main()
