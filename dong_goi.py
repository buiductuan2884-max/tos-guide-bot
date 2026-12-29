# Đóng gói Guide Bot cho bản tải online: python dong_goi.py 0.2  ->  GuideBot.zip
import sys, zipfile, pathlib
M = pathlib.Path(__file__).resolve().parent.parent / "guide_bot_mod"
with zipfile.ZipFile(pathlib.Path(__file__).with_name("GuideBot.zip"), "w", zipfile.ZIP_DEFLATED) as z:
    for f in sorted([*M.glob("zz_guide_*.rpy"), *M.glob("guide_*.png")]): z.write(f, "game/" + f.name)
    z.writestr("version.txt", sys.argv[1] + "\n")
    print(*z.namelist(), sep="\n")
