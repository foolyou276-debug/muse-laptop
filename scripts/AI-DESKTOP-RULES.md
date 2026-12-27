# AI Virtual Desktop — Strict Rules (27 Dec 2026)
1. /tmp sirf 512MB tmpfs hai — bada download/.deb/tarball/extraction /tmp mein nahi. Hamesha ~/workspace/tmp (TMPDIR=$HOME/workspace/tmp) aur ~/workspace use karo.
2. / overlay 7.5GB, VM reset par ud sakta hai — browsers (PLAYWRIGHT_BROWSERS_PATH=~/workspace/browsers), ai_venv, VS Code data/extensions, Chrome profile, setup scripts sirf ~/workspace mein; apt ke baad apt-get clean.
3. Host shared RAM tight, hamare processes ~490MB — lightweight Openbox + Xvfb (:99, 1280x720), Electron/Chromium --disable-gpu --no-sandbox, ek time par 1-2 GUI apps, kam tabs.
4. Setup/test complete hote hi report: test_screen.png Vision se dikha?, ai-chromium/ai-code/agy status, df -h / space.

## Name
Is AI Virtual Desktop ka naam **ZERO7X PCX** hai (Madara ne 27 Dec 2026 ko rakha).
