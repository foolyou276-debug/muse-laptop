import tkinter as tk, subprocess, os
from PIL import Image, ImageTk
import os
apps=[(n,os.path.expanduser(i),os.path.expanduser(c)) for n,i,c in [("This PC","~/workspace/icons/thispc.png","~/workspace/bin/ai-thispc"),
("Chromium","~/workspace/icons/chromium.png","~/workspace/bin/ai-chromium"),
("CapCut","~/workspace/icons/capcut.png","~/workspace/bin/ai-capcut"),
("Pinterest","~/workspace/icons/pinterest.png","~/workspace/bin/ai-pinterest"),
("GitHub","~/workspace/icons/github.png","~/workspace/bin/ai-github"),
("VS Code","~/workspace/icons/vscode-icon.png","~/workspace/bin/ai-code"),
("Arke","~/workspace/icons/arke.png","~/workspace/bin/ai-arke"),
("PhotoCraft","~/workspace/icons/photocraft.png","~/workspace/bin/ai-photocraft"),
("Rustyard","~/workspace/icons/rustyard.png","~/workspace/bin/ai-rustyard"),
("Zed","~/workspace/icons/zed.png","~/workspace/bin/ai-zed")]]
wall=Image.open(os.path.expanduser("~/workspace/tmp/wallpaper-1280.png")).convert("RGB")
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
