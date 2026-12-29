# Đóng gói bản tải online: python dong_goi.py  ->  GuideBot.zip và moi_nhat.txt (bot đọc file này để biết có bản mới).
# Tăng GUIDE_VERSION trong zz_guide_news.rpy trước khi chạy. Release phải có đủ: cai.ps1, GuideBot.zip, VietHoa.zip, moi_nhat.txt.
import re, zipfile, pathlib
H = pathlib.Path(__file__).resolve().parent; M = H.parent / "guide_bot_mod"
ver = re.search(r'GUIDE_VERSION = "([\d.]+)"', (M / "zz_guide_news.rpy").read_text("utf-8"))[1]
viet = zipfile.ZipFile(H.parent / "viet_hoa/goi/VietHoa.zip").read("version.txt").decode().strip()
with zipfile.ZipFile(H / "GuideBot.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for f in sorted([*M.glob("zz_guide_*.rpy"), *M.glob("guide_*.png")]): z.write(f, "game/" + f.name)
    z.writestr("version.txt", ver + "\n")
    print(*z.namelist(), sep="\n")
(H / "moi_nhat.txt").write_text(f"{ver} {viet}\n", "ascii", newline="\n")
print((H / "moi_nhat.txt").read_text())
