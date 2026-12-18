#!/usr/bin/env python3
"""Render slanted (sheared) preview cards for style-picker.
usage: cards.py OUTDIR W H SHEAR image1 [image2 ...]   -> prints "src<TAB>card" per image
"""
import hashlib, os, sys
from PIL import Image, ImageDraw

out, W, H, k = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4])
os.makedirs(out, exist_ok=True)
off = int(round(k * H))
for src in sys.argv[5:]:
    st = os.stat(src)
    key = hashlib.sha1(f"{src}{st.st_mtime}{W}{H}{k}".encode()).hexdigest()[:16]
    dst = os.path.join(out, key + ".png")
    if not os.path.exists(dst):
        im = Image.open(src).convert("RGB")
        # cover-crop the source to the card's full (pre-shear) box
        tw, th = W + off, H
        s = max(tw / im.width, th / im.height)
        im = im.resize((max(tw, round(im.width * s)), max(th, round(im.height * s))), Image.LANCZOS)
        l, t = (im.width - tw) // 2, (im.height - th) // 2
        im = im.crop((l, t, l + tw, t + th)).convert("RGBA")
        # parallelogram mask: top edge shifted right by `off`
        mask = Image.new("L", (tw, th), 0)
        ImageDraw.Draw(mask).polygon([(off, 0), (tw, 0), (W, th), (0, th)], fill=255)
        card = Image.new("RGBA", (tw, th), (0, 0, 0, 0))
        card.paste(im, (0, 0), mask)
        ImageDraw.Draw(card).line([(off, 0), (tw - 1, 0), (W - 1, th - 1), (0, th - 1), (off, 0)],
                                  fill=(205, 214, 244, 90), width=2)
        card.save(dst)
    print(f"{src}\t{dst}")
