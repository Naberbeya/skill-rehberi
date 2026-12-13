import json
from pathlib import Path
from tr import TR, CATS

ROOT = Path(__file__).resolve().parent
catalog = json.dumps({"cats": CATS, "tr": TR}, ensure_ascii=False).replace("</", "<\\/")
html = (ROOT / "template.html").read_text(encoding="utf-8")
for key, fname in (("/*__GSAP__*/", "gsap.min.js"), ("/*__LENIS__*/", "lenis.min.js")):
    js = (ROOT / fname).read_text(encoding="utf-8").replace("</script", "<\\/script")
    html = html.replace(key, js)
html = html.replace("/*__CATALOG__*/null", catalog)
(ROOT / "index.html").write_text(html, encoding="utf-8")
print(f"index.html üretildi ({round(len(html) / 1024, 1)} KB, {len(CATS)} kategori, {len(TR)} sözlük kaydı)")
