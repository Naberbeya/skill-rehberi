# Skill Komut Rehberi

Bilgisayarındaki herhangi bir skill klasörünü (`~/.agents/skills`, `~/.claude/skills` veya herhangi bir proje/depo klasörü) tarayıp içindeki tüm `SKILL.md` dosyalarını otomatik kategorilere ayıran ve Türkçe/özgün özetlerini çıkaran tek dosyalık web uygulaması.

**Web'de aç:** https://naberbeya.github.io/skill-rehberi/ (294 skill hazır listelenir; kendi klasörünü de tarayabilirsin).

## Özellikler

- **Sunucusuz, tamamen yerel:** `index.html` dosyasını herhangi bir bilgisayarda doğrudan tarayıcıda açman yeterli; seçilen dosyalar hiçbir yere yüklenmez.
- **Klasör seçme ve sürükle-bırak:** **Klasör Seç**, **+ Klasör Ekle**, **Dosya Seç** düğmeleri veya klasörü doğrudan pencereye sürükleyip bırakma desteği.
- **Otomatik skill tarama ve özetleme:**
  - Alt klasörlerdeki tüm `SKILL.md` dosyalarının YAML üst bilgisini (`name`, `description`, `argument-hint`), bölüm başlıklarını (`##`), satır sayılarını ve yardımcı dosyalarını tarar.
  - `.claude-plugin/plugin.json` ve `.codex-plugin/plugin.json` eklenti ön eklerini otomatik algılar.
  - Her skill için ne işe yaradığını, ne zaman kullanılacağını, örnek çağrıyı ve kategorisini çıkarır.
- **Tek tıkla Markdown rapor:** **Özeti İndir (.md)** düğmesiyle taranan tüm skill'lerin toplu özet raporunu (`skill-ozeti.md`) indirebilirsin.
- **Yerel hatırlama:** Son taradığın liste yalnızca kendi tarayıcının yerel önbelleğinde (`IndexedDB`) tutulur; **Sıfırla** ile istediğin an temizlenir.

## Kullanım

1. `index.html` dosyasını tarayıcıda aç.
2. **Klasör Seç ve Tara** düğmesine tıkla (veya skill klasörünü sayfaya sürükle).
   - macOS dosya seçicide gizli klasörleri (`~/.agents/skills`, `~/.claude/skills`) görmek için `⌘ + ⇧ + .` veya doğrudan yol girmek için `⌘ + ⇧ + G` kısayolunu kullanabilirsin.
3. Kartlardan komutları kopyala, kategori/kaynak bazında filtrele, `SKILL.md` kodunu incele veya **Özeti İndir (.md)** ile raporu dışa aktar.

## Geliştirme / Yeniden Derleme

Şablon (`template.html`) veya kategori/sözlük (`tr.py`) üzerinde değişiklik yaptıktan sonra tek dosyalık `index.html` çıktısını yenilemek için:

```bash
python3 build.py
```
