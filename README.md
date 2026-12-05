# Etimokart - tum paket (masaustu + Android)

Dosyalar
- etimokart.py        Masaustu (Tkinter) arayuzu
- main.py + core.py   Android / Kivy arayuzu
- api.py, hata_kaydi.py, logo.ico   Ortak dosyalar
- buildozer.spec, icon.png          Android derleme ayari
- derle.bat (Windows), derle_mac.command (macOS), derle_linux.sh (Linux/Pi), calistir.sh / calistir.bat (kaynaktan calistir)
- .github/workflows/build.yml       Hepsini GitHub'da derler

## GitHub'a yukleme (onemli)
Gizli klasorler (.github) web'den surukle-birak ile yuklenmeyebilir. Bu yuzden:
1. Zip'i ac. `.github` HARIC tum dosyalari GitHub deposuna yukle (Add file > Upload files).
2. Depoda **Add file > Create new file** de. Dosya adi kutusuna `.github/workflows/build.yml` yaz (her `/` klasor acar).
   Icerigine `workflow_build.yml` dosyasinin tum metnini yapistir, **Commit** et.
3. Ayni sekilde `.github/workflows/anahtar.yml` olustur, icerigine `workflow_anahtar.yml` metnini yapistir.

## Derleme
Actions > "Etimokart derle" > Run workflow. Kutularla masaustu / APK / AAB sec. Sunucu adresini yazabilirsin.
Bitince sayfanin altindaki Artifacts'tan indir.

## AAB (Google Play) - bilgisayarda hicbir sey kurmadan
1. Actions > "Anahtar olustur" > Run workflow (tek seferlik). Bitince Artifacts'tan `etimokart-anahtar` indir.
2. Zip'teki `etimokart-yukleme.keystore` dosyasini GUVENLI BIR YERE yedekle (kaybedersen Play'e guncelleme yukleyemezsin). `BILGILER.txt` icindeki 4 degeri Settings > Secrets and variables > Actions > New repository secret ile ekle. Sonra bu artifact'i sil.
3. "Etimokart derle" > Run workflow > "aab" kutusunu isaretle. Cikti: Artifacts > etimokart-aab.
4. Her Play guncellemesinde buildozer.spec icindeki `version` degerini artir.

## Veri / hata dosyalari
Ayar: Windows %APPDATA%\etimokart · macOS ~/Library/Application Support/Etimokart · Linux ~/.config/etimokart · Android uygulamanin ozel klasoru
hata.txt: ayni klasor; Android'de Android/data/org.etimokart.etimokart/files/etimokart/
