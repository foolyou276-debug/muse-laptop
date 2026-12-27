#!/usr/bin/env python3
import os, subprocess, sys
ENV = {**os.environ, "DISPLAY": ":99"}
def run(*args):
    subprocess.run(args, env=ENV, check=True)
cmd = sys.argv[1] if len(sys.argv) > 1 else "snap"
if cmd == "snap":
    out = sys.argv[2] if len(sys.argv) > 2 else "/tmp/screen.png"
    run("scrot", "-o", out)
    print(out)
elif cmd == "click":
    run("xdotool", "mousemove", sys.argv[2], sys.argv[3], "click", "1")
elif cmd == "doubleclick":
    run("xdotool", "mousemove", sys.argv[2], sys.argv[3], "click", "--repeat", "2", "1")
elif cmd == "type":
    run("xdotool", "type", "--delay", "20", sys.argv[2])
elif cmd == "key":
    run("xdotool", "key", sys.argv[2])
elif cmd == "grid":
    out = sys.argv[2] if len(sys.argv) > 2 else str(__import__("pathlib").Path.home()/"workspace/tmp/grid.png")
    tmp = "/tmp/_grid_raw.png"
    run("scrot", "-o", tmp)
    from PIL import Image, ImageDraw
    im = Image.open(tmp).convert("RGB")
    d = ImageDraw.Draw(im)
    w, h = im.size
    for x in range(0, w, 100):
        d.line([(x,0),(x,h)], fill=(255,0,0), width=1)
        d.text((x+2,2), str(x), fill=(255,0,0))
    for y in range(0, h, 100):
        d.line([(0,y),(w,y)], fill=(255,0,0), width=1)
        d.text((2,y+2), str(y), fill=(255,0,0))
    im.save(out)
    print(out)
else:
    print("Usage: snap [path] | click x y | doubleclick x y | type text | key combo")
    sys.exit(1)
