import tkinter as tk, subprocess, os
from PIL import Image, ImageTk
apps=[("This PC","/home/hatch/workspace/icons/thispc.png","/home/hatch/workspace/bin/ai-thispc"),
("Chromium","/home/hatch/workspace/icons/chromium.png","/home/hatch/workspace/bin/ai-chromium"),
("CapCut","/home/hatch/workspace/icons/capcut.png","/home/hatch/workspace/bin/ai-capcut"),
("Pinterest","/home/hatch/workspace/icons/pinterest.png","/home/hatch/workspace/bin/ai-pinterest"),
("GitHub","/home/hatch/workspace/icons/github.png","/home/hatch/workspace/bin/ai-github"),
("VS Code","/home/hatch/workspace/icons/vscode-icon.png","/home/hatch/workspace/bin/ai-code"),
("Arke","/home/hatch/workspace/icons/arke.png","/home/hatch/workspace/bin/ai-arke"),
("PhotoCraft","/home/hatch/workspace/icons/photocraft.png","/home/hatch/workspace/bin/ai-photocraft"),
("Rustyard","/home/hatch/workspace/icons/rustyard.png","/home/hatch/workspace/bin/ai-rustyard"),
("Zed","/home/hatch/workspace/icons/zed.png","/home/hatch/workspace/bin/ai-zed")]
wall=Image.open("/home/hatch/workspace/tmp/wallpaper-1280.png").convert("RGB")
root=tk.Tk(); root.overrideredirect(True); root.geometry("96x640+12+12")
root.update_idletasks()
try:
    import subprocess as _sp
    _sp.run(["xdotool","search","--name","tk","set_window","--overrideredirect","1"],env={**__import__("os").environ,"DISPLAY":":99"})
except Exception: pass
root.lower()
bg=ImageTk.PhotoImage(wall.crop((12,12,108,652)))
cv=tk.Canvas(root,width=96,height=640,highlightthickness=0,bd=0); cv.pack(); cv.create_image(0,0,anchor="nw",image=bg)
imgs=[bg]
y=8
for name,icon,cmd in apps:
    im=Image.open(icon).convert("RGBA").resize((40,40))
    # composite on wallpaper crop so truly transparent look
    patch=wall.crop((12+28,12+y,12+68,12+y+40)).convert("RGBA"); patch.alpha_composite(im)
    ph=ImageTk.PhotoImage(patch); imgs.append(ph)
    item=cv.create_image(48,y,anchor="n",image=ph)
    txt=cv.create_text(48,y+44,anchor="n",text=name,fill="white",font=("Sans",9))
    for it in (item,txt):
        cv.tag_bind(it,"<Button-1>",lambda e,c=cmd: subprocess.Popen([c],env={**os.environ,"DISPLAY":":99"}))
    y+=70
def _lower():
    root.lower(); root.after(2000,_lower)
root.after(500,_lower)
root.mainloop()
