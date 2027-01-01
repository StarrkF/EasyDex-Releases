<p align="center">
  <img src="./assets/easydex-logo.png" alt="EasyDex Logo" width="88" height="88" />
</p>

<h1 align="center">EasyDex</h1>

<p align="center">
  <strong>Keyboard-first, offline-capable desktop productivity launcher for Windows &amp; macOS (Apple Silicon)</strong><br />
  <strong>Windows ve macOS (Apple Silicon) için klavye odaklı, çevrimdışı çalışabilen masaüstü üretkenlik başlatıcısı</strong>
</p>

<p align="center">
  <a href="https://github.com/StarrkF/EasyDex-Releases/releases/latest">
    <img src="https://img.shields.io/github/v/release/StarrkF/EasyDex-Releases?label=latest%20release&color=84cc16" alt="Latest Release" />
  </a>
  <a href="https://github.com/StarrkF/EasyDex-Releases/releases/latest">
    <img src="https://img.shields.io/badge/Windows-10%20%2F%2011%20(x64)-0078D4" alt="Windows x64" />
  </a>
  <a href="https://github.com/StarrkF/EasyDex-Releases/releases/latest">
    <img src="https://img.shields.io/badge/macOS-Apple%20Silicon%20(M1--M4)-111111" alt="macOS Apple Silicon" />
  </a>
  <a href="./SECURITY.md">
    <img src="https://img.shields.io/badge/Security-SHA256%20%2B%20CI%20Audited-16a34a" alt="Security Verified" />
  </a>
</p>

<p align="center">
  <a href="#english"><strong>English</strong></a> ·
  <a href="#downloads"><strong>Downloads</strong></a> ·
  <a href="#türkçe"><strong>Türkçe</strong></a> ·
  <a href="#indirme"><strong>İndir</strong></a> ·
  <a href="./SECURITY.md"><strong>Security / Güvenlik</strong></a>
</p>

---

<a id="english"></a>

## English

**EasyDex** opens instantly with `Alt + Space` on Windows (`⌘ + Space` on macOS) and puts application launching, indexed file search, Quick Look file inspection, clipboard history (text + images), offline converters, developer utilities, image compression, archive management, and system diagnostics into a single Rust + Tauri 2 native window.

No cloud account. No subscription. No background telemetry.

<a id="downloads"></a>

### Download Latest Release

All official installers and `SHA256SUMS.txt` checksums are published on the [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) page:

| Platform | Architecture | Package | Direct Link |
|---|---|---|---|
| **Windows 10 / 11** | `x64` (64-bit) | NSIS Setup (`.exe`) | [**Download Windows Installer (.exe)**](https://github.com/StarrkF/EasyDex-Releases/releases/latest/download/EasyDex_0.1.0_x64-setup.exe) |
| **macOS 13+** | `aarch64` (Apple Silicon M1–M4) | Disk Image (`.dmg`) | [**Download macOS Installer (.dmg)**](https://github.com/StarrkF/EasyDex-Releases/releases/latest/download/EasyDex_0.1.0_aarch64.dmg) |
| **Checksums** | SHA-256 + CI Security Gate | `SHA256SUMS.txt` | [**View Checksums & Release Notes**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) |

> Read [**SECURITY.md**](./SECURITY.md) for SHA-256 verification commands, CI `cargo audit` & static safety checks, CSP network rules, and clipboard secret filtering details.

---

### How EasyDex Compares to Alternatives

Most desktop launchers trade off platform support, memory usage, or privacy: Electron-based tools keep a Node/Chromium runtime in RAM, cloud-tied launchers push account sign-ins, and bare-bones launchers require dozens of third-party plugins for everyday developer and media tasks.

| Capability | EasyDex | Raycast | PowerToys Run | macOS Spotlight |
|---|---|---|---|---|
| **Windows 10/11 + macOS Apple Silicon** | **Both (Windows-first)** | macOS (Windows beta/waitlist) | Windows only | macOS only |
| **Engine & Idle Footprint** | **Rust + Tauri 2 + SQLite WAL** | Native Swift | .NET / WPF | Native macOS |
| **Account / Telemetry Required** | **None (0 background calls)** | Optional account + telemetry | Microsoft telemetry opt-out | Apple OS services |
| **Clipboard History (Text + Images + Secret Filter)** | **Built-in (blocks JWT/API keys/passwords)** | Built-in | Separate tool / basic | Not included |
| **Spacebar Quick Look (PDF, `.xlsx`, `.docx`, `.pptx`, `.zip`/`.7z`, Media, Code)** | **Built-in on Windows & macOS (Pure Rust)** | Relies on macOS Finder Quick Look | Separate Peek utility | macOS Quick Look |
| **Local Image Optimizer (Before/After WebP, JPG, PNG)** | **Built-in full-window studio** | Requires extension | Separate Image Resizer | Not included |
| **Archive Studio (`.zip`, `.7z`, `.tar.gz` inspect, compress & extract)** | **Built-in (Zip-Slip & Zip-Bomb guarded)** | Requires extension | Not included | Double-click extract only |
| **Offline QR Code Generator (URL, Text, Wi-Fi)** | **Built-in (`qr ...`, PNG/SVG)** | Requires extension | Not included | Not included |
| **Developer Toolbox (`port`, `uuid`, `pass`, `sha256`, `b64`, `json`, `ts`)** | **Built-in offline** | Extensions | Partial | Not included |
| **System Monitor, Grouped Process Tree, Safe Temp Cleaner & Disk Analyzer** | **Built-in** | Separate extensions | Separate utilities | Activity Monitor app |
| **Network Ping / Jitter / Speed Test & DNS Flush** | **Built-in** | Extensions | Not included | Not included |

---

### Performance & Security Architecture

- **Instant Cold Start (`SQLite Index Cache`):** Installed applications and up to **25,000** user files (`Desktop`, `Documents`, `Downloads`, `Pictures`, and developer folders like `code` / `Projects`) load immediately from a local SQLite WAL cache on frame 1, while an event-driven filesystem watcher (`notify`) applies live file creations, renames, and downloads in O(1) without polling.
- **Zero-SQLite Search Hot Path:** Every keystroke runs fuzzy matching (`nucleo-matcher`) against an immutable in-memory `Arc<SearchCacheSnapshot>` off the UI thread.
- **Direct Win32 & Native macOS Calls:** Volume, mute, screen lock, sleep, region/fullscreen screenshots, screen color eyedropper, and auto-paste call Win32 COM/GDI APIs directly on Windows (`<200ms`, no slow PowerShell subprocesses) and native frameworks on macOS (including frosted-glass `HudWindow` vibrancy and menu-bar accessory mode).
- **Non-Blocking GPU & Process Telemetry:** GPU utilization queries run on an isolated background cache thread so opening or refreshing System Monitor never stalls the UI.
- **Privacy by Default:** Clipboard monitoring uses OS-level `WM_CLIPBOARDUPDATE` events (`0%` idle CPU) and automatically drops API keys, `Bearer` tokens, JWTs, SSH private keys, and CSPRNG passwords generated via `pass`.

---

### What You Can Do Out of the Box

#### Search, Files & Context Actions
- **Applications & 32 OS Settings:** Launch apps with real icons or jump straight to system pages (`Apps & Features`, `Display`, `Sound`, `Wi-Fi`, `Bluetooth`, `Windows Update`, `Firewall`, `Startup Apps`, `Personalization`).
- **Context Menu (Right-Click or `⋯`):** Open, Quick Look preview, Reveal in Folder, Copy Path, **Rename** files/folders in place, **Delete** with confirmation, Generate QR, or Uninstall applications.
- **Custom App Aliases:** Bind `code` to VS Code (or `idea` to IntelliJ), then type `code my-project` to open that folder directly in your editor.
- **Spacebar Quick Look:** Press `Space` (while navigating results) or `Shift + Space` to preview images, code, PDFs, audio/video, `.docx`, `.pptx`, multi-sheet `.xlsx`/`.xls`/`.ods` spreadsheets, and `.zip`/`.7z`/`.tar.gz` archives without opening heavy external apps.

#### Built-in Local Studios
- **Image Optimizer Studio:** Drag & drop or open from any image search result. Full-window proportional **Before / After** 120fps split slider, live savings badge, resize presets, and lossless/lossy conversion between **WebP, JPG, and PNG** (Save as `_optimized` copy or overwrite with confirmation).
- **Archive & Compression:** Compress files/folders into `.zip`, `.7z`, or `.tar.gz`, browse entries inside archives, and extract single files or whole archives to a chosen folder.
- **QR Code Generator (`qr <text>`):** Instant offline ISO/IEC 18004 QR codes for URLs, plain text, and Wi-Fi credentials (`WPA`/`WEP`/open) with one-click **Copy PNG**, **Copy SVG**, and download.
- **Rich Clipboard History (Text + Images):** Stores up to 500 text/URL/color/code/screenshot entries with domain badges, HEX color swatches, image thumbnails, pinning, and **Auto-Paste** into your previous active window.

#### Inline Commands Cheat Sheet

| Type in EasyDex | What Happens |
|---|---|
| `125 * 8` or `15% of 2400` | Instant math & percentage evaluation (`Enter` copies) |
| `100 km to mi` · `32 c to f` · `2048 mb to gb` | Offline length, weight, temperature, time & data conversion |
| `15:00 est to ist` | Offline timezone conversion |
| `#a3e635 to rgb` · `sha256 EasyDex` | Color space (`RGB`/`HSL`) & offline SHA-256 digest |
| `tr hello world` / `en merhaba dünya` | Keyless inline EN ↔ TR translation card |
| `qr https://github.com` | Opens QR studio pre-filled with your text or URL |
| `n Deploy Friday 14:00` (or `n`) | Saves an instant scratchpad note (or lists recent notes) |
| `port` or `port 5173` | Lists listening TCP ports with PID/process name + one-click Kill |
| `uuid` · `pass 24` · `ts` · `b64 encode hi` · `json` | Offline developer utilities (`pass` never writes to history) |
| `!g` · `!yt` · `!gh` · `!mdn` · `!npm` · `!so` · `!ddg` | Web bangs — searches directly in your default browser |
| `vol 40` · `mute` · `lock` · `sleep` · `screenshot` · `color` | Instant OS actions & screen pixel HEX/RGB eyedropper |

#### Personalization
- **6 Themes:** `Dark`, `OLED` (`#030304`), `Midnight`, `Nord`, `Warm`, `Light` (+ optional macOS Frosted Glass vibrancy).
- **16 Accent Colors & 3 Window Sizes:** `Compact`, `Normal`, and `Large` presets auto-scaled to your monitor DPI, plus live global shortcut recorder with OS conflict warnings and full **English / Türkçe** UI localization.

---

### Installation & First Launch

#### Windows (10 / 11 x64)
1. Download `EasyDex_0.1.0_x64-setup.exe` from [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest).
2. *(Optional)* Verify SHA-256 in PowerShell:
   ```powershell
   Get-FileHash .\EasyDex_0.1.0_x64-setup.exe -Algorithm SHA256
   ```
3. Run the installer. Because independent builds do not carry a paid commercial Windows EV certificate, SmartScreen may show an initial prompt — click **More info → Run anyway** after verifying the SHA-256 hash.
4. Press **`Alt + Space`** anywhere to open or hide EasyDex.

#### macOS (Apple Silicon — macOS 13+)

**Option 1 — Homebrew One-Line Install (Recommended):**
```bash
brew tap starrkf/easydex-releases https://github.com/StarrkF/EasyDex-Releases && brew trust starrkf/easydex-releases && brew install --cask easydex && xattr -cr /Applications/EasyDex.app && open -a EasyDex
```
To update later: `brew upgrade --cask easydex && xattr -cr /Applications/EasyDex.app`

**Option 2 — Manual `.dmg` Installer:**
1. Download `EasyDex_0.1.0_aarch64.dmg` from [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest).
2. *(Optional)* Verify SHA-256 in Terminal:
   ```bash
   shasum -a 256 EasyDex_0.1.0_aarch64.dmg
   ```
3. Open the `.dmg` and drag **`EasyDex.app`** into **`Applications`**.
4. Clear the unsigned quarantine flag once before first launch:
   ```bash
   xattr -cr /Applications/EasyDex.app
   ```
5. Launch **EasyDex**. It runs cleanly in the macOS menu bar (hidden from Dock & `⌘ + Tab`) and guides you through freeing `⌘ + Space` from Spotlight if you want `⌘ + Space` as your global shortcut.

---

<a id="türkçe"></a>

## Türkçe

**EasyDex**, Windows'ta `Alt + Space` (macOS'ta `⌘ + Space`) ile anında açılan; uygulama başlatma, indekslenmiş dosya arama, Quick Look dosya önizleme, metin + görsel pano geçmişi, çevrimdışı dönüştürücüler, geliştirici araçları, görsel sıkıştırma, arşiv yönetimi ve sistem izlemeyi tek bir yerel **Rust + Tauri 2** penceresinde birleştiren masaüstü üretkenlik başlatıcısıdır.

Bulut hesabı istemez. Abonelik gerektirmez. Arka planda veri toplamaz.

<a id="indirme"></a>

### Son Sürümü İndir

Tüm resmi kurulum paketleri ve `SHA256SUMS.txt` doğrulama özetleri [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) sayfasında yayınlanır:

| Platform | Mimari | Paket Türü | İndirme Bağlantısı |
|---|---|---|---|
| **Windows 10 / 11** | `x64` (64-bit) | NSIS Kurulum (`.exe`) | [**Windows Kurulum Paketi İndir (.exe)**](https://github.com/StarrkF/EasyDex-Releases/releases/latest/download/EasyDex_0.1.0_x64-setup.exe) |
| **macOS 13+** | `aarch64` (Apple Silicon M1–M4) | Disk Kalıbı (`.dmg`) | [**macOS Kurulum Paketi İndir (.dmg)**](https://github.com/StarrkF/EasyDex-Releases/releases/latest/download/EasyDex_0.1.0_aarch64.dmg) |
| **Doğrulama** | SHA-256 + CI Güvenlik Kapısı | `SHA256SUMS.txt` | [**SHA-256 Özetleri ve Sürüm Notları**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) |

> SHA-256 doğrulama komutları, CI `cargo audit` güvenlik kontrolleri, CSP ağ kuralları ve pano sır filtreleme detayları için [**SECURITY.md**](./SECURITY.md) dosyasını inceleyebilirsiniz.

---

### Alternatiflerden Farkı Nedir?

Mevcut başlatıcıların çoğu platform desteği, bellek tüketimi veya gizlilikten ödün verir: Electron tabanlı araçlar arka planda sürekli yüksek RAM tüketir, bulut odaklı başlatıcılar hesap açmaya zorlar, temel başlatıcılar ise günlük geliştirici ve medya işleri için onlarca eklenti kurmanızı gerektirir.

| Özellik | EasyDex | Raycast | PowerToys Run | macOS Spotlight |
|---|---|---|---|---|
| **Windows 10/11 + macOS Apple Silicon** | **İkisi de (Windows öncelikli)** | macOS (Windows bekleme listeli/beta) | Yalnızca Windows | Yalnızca macOS |
| **Altyapı ve Kaynak Tüketimi** | **Rust + Tauri 2 + SQLite WAL** | Yerel Swift | .NET / WPF | Yerel macOS |
| **Hesap / Telemetri Zorunluluğu** | **Yok (arka planda 0 ağ isteği)** | İsteğe bağlı hesap + telemetri | Microsoft telemetri ayarı | Apple sistem servisleri |
| **Pano Geçmişi (Metin + Görsel + Sır Filtresi)** | **Yerleşik (JWT/API key/parola filtreli)** | Yerleşik | Ayrı araç / temel | Yok |
| **`Space` ile Quick Look (PDF, `.xlsx`, `.docx`, `.pptx`, `.zip`/`.7z`, Medya, Kod)** | **Windows ve macOS'ta yerleşik (Saf Rust)** | macOS Finder Quick Look'a bağlı | Ayrı Peek aracı | macOS Quick Look |
| **Yerel Görsel Dönüştürücü (Önce/Sonra WebP, JPG, PNG)** | **Yerleşik tam pencere stüdyo** | Eklenti gerektirir | Ayrı Image Resizer | Yok |
| **Arşiv Yöneticisi (`.zip`, `.7z`, `.tar.gz` inceleme, sıkıştırma, çıkartma)** | **Yerleşik (Zip-Slip & Zip-Bomb korumalı)** | Eklenti gerektirir | Yok | Yalnızca çift tıkla açma |
| **Çevrimdışı QR Kod Üretici (URL, Metin, Wi-Fi)** | **Yerleşik (`qr ...`, PNG/SVG)** | Eklenti gerektirir | Yok | Yok |
| **Geliştirici Araçları (`port`, `uuid`, `pass`, `sha256`, `b64`, `json`, `ts`)** | **Yerleşik ve çevrimdışı** | Eklenti gerektirir | Kısmi | Yok |
| **Sistem İzleyici, Ağaç Süreç Görünümü, Güvenli Temp Temizleyici & Disk Analizi** | **Yerleşik** | Ayrı eklentiler | Ayrı araçlar | Etkinlik İzleyicisi |
| **Ağ Ping / Jitter / Hız Testi & DNS Temizleme** | **Yerleşik** | Eklenti gerektirir | Yok | Yok |

---

### Performans ve Güvenlik Mimarisi

- **Soğuk Açılışta Sıfır Bekleme (`SQLite İndeks Önbelleği`):** Kurulu uygulamalar ve **25.000**'e kadar kullanıcı dosyası (`Desktop`, `Documents`, `Downloads`, `Pictures` ve `code` / `Projects` gibi proje klasörleri) açılış anında doğrudan yerel SQLite WAL önbelleğinden RAM'e yüklenir. Olay tabanlı dosya izleyici (`notify`) yeni indirilen veya adı değişen dosyaları diski baştan taramadan O(1) sürede aramaya ekler.
- **Sıcak Arama Yolunda Sıfır Disk Okuması:** Yazdığınız her harf, arayüz thread'ini kilitlemeden bellek içindeki `Arc<SearchCacheSnapshot>` üzerinde `nucleo-matcher` ile aranır.
- **Doğrudan Win32 ve Yerel macOS Çağrıları:** Ses seviyesi, sessize alma, ekran kilidi, uyku, ekran görüntüsü, piksel renk seçici ve otomatik yapıştırma Windows'ta yavaş PowerShell süreçleri yerine doğrudan Win32 API'leriyle (`<200ms`), macOS'ta ise yerel sistem çağrılarıyla (buzlu cam `HudWindow` efekti ve Menü Çubuğu modu dahil) çalışır.
- **Ayrıştırılmış Arka Plan GPU Sorgusu:** Windows GPU kullanım ölçümü bağımsız bir önbellek thread'inde çalışır; Sistem İzleyici hiçbir zaman takılmaz.
- **Varsayılan Gizlilik:** Canlı pano dinleyicisi boşta `%0` CPU tüketir; API anahtarları (`ghp_*`, `sk-*`), `Bearer` token'ları, JWT dizeleri, SSH özel anahtarları ve `pass` komutuyla üretilen parolalar veritabanına asla kaydedilmez.

---

### Eklenti Kurmadan Hazır Gelen Özellikler

#### Arama, Dosyalar ve Bağlam Menüsü
- **Uygulamalar ve 32 İşletim Sistemi Ayarı:** Gerçek ikonlarıyla uygulamaları başlatın veya doğrudan sistem ayarlarına (`Ekle Kaldır`, `Ekran`, `Ses`, `Wi-Fi`, `Bluetooth`, `Windows Update`, `Güvenlik Duvarı`, `Başlangıç Uygulamaları`, `Kişiselleştirme`) atlayın.
- **Bağlam Menüsü (Sağ Tık veya `⋯` Butonu):** Aç, Hızlı Önizleme, Konumu Aç, Yolu Kopyala, dosya/klasör **Yeniden Adlandır**, onaylı **Kalıcı Sil**, QR Kod Üret veya Uygulamayı Kaldır.
- **Özel Uygulama Aliasları:** `code` kısaltmasını VS Code'a bağlayın; `code projem` yazarak klasörü tek `Enter` ile editörde açın.
- **`Space` ile Quick Look Önizleme:** Sonuçlarda gezinirken `Space` (veya her an `Shift + Space`) tuşuyla görselleri, kod dosyalarını, PDF'leri, ses/videoları, `.docx`, `.pptx`, çok sayfalı `.xlsx`/`.xls`/`.ods` tablolarını ve `.zip`/`.7z`/`.tar.gz` arşivlerinin içini harici program açmadan inceleyin.

#### Yerleşik Stüdyo Modülleri
- **Görsel Dönüştürücü Stüdyosu:** Sürükle-bırak veya aramadaki bir görselden doğrudan açın. Tam pencere oransal **Önce / Sonra** 120fps karşılaştırma çizgisi, canlı kazanç yüzdesi, boyutlandırma ve **WebP, JPG, PNG** dönüşümü (*Kopya Olarak Kaydet* veya onaylı *Üzerine Kaydet*).
- **Arşiv & Sıkıştırma:** Dosya ve klasörleri `.zip`, `.7z` veya `.tar.gz` olarak sıkıştırın; arşiv içindeki dosyaları arayıp istediğiniz hedef klasöre çıkartın.
- **QR Kod Üretici (`qr <metin>`):** URL, metin ve Wi-Fi ağ bilgileri için %100 çevrimdışı QR kod üretimi; tek tıkla **PNG Kopyala**, **SVG Kopyala** veya indir.
- **Zengin Pano Geçmişi (Metin + Görsel):** Kopyalanan metinleri, bağlantıları (domain rozetli), HEX renklerini, kod bloklarını ve **ekran görüntülerini/resimleri** küçük önizlemeyle tutar; tıkladığınızda önceki pencereye otomatik yapıştırır (`Auto-Paste`).

#### Hızlı Komut Rehberi

| Arama Çubuğuna Yazın | Ne Yapar? |
|---|---|
| `125 * 8` veya `15% of 2400` | Anlık matematik ve yüzde hesabı (`Enter` ile kopyalar) |
| `100 km to mi` · `32 c to f` · `2048 mb to gb` | Çevrimdışı uzunluk, ağırlık, sıcaklık, süre ve veri dönüşümü |
| `15:00 est to ist` | Çevrimdışı saat dilimi dönüşümü |
| `#a3e635 to rgb` · `sha256 EasyDex` | Renk dönüşümü (`RGB`/`HSL`) ve çevrimdışı SHA-256 özeti |
| `tr hello world` / `en merhaba dünya` | Anahtarsız satır içi EN ↔ TR canlı çeviri kartı |
| `qr https://github.com` | Metin veya bağlantı ile QR Kod Üreticiyi hazır açar |
| `n Cuma 14:00 toplantı` (veya `n`) | Tek `Enter` ile hızlı not kaydeder (`n` ile notları listeler) |
| `port` veya `port 5173` | Dinlenen TCP portlarını ve PID'leri listeler, tek tıkla kapatır |
| `uuid` · `pass 24` · `ts` · `b64 encode selam` · `json` | Çevrimdışı geliştirici araçları (`pass` geçmişe kaydedilmez) |
| `!g` · `!yt` · `!gh` · `!mdn` · `!npm` · `!so` · `!ddg` | Web kısayolları — doğrudan varsayılan tarayıcıda arar |
| `vol 40` · `mute` · `lock` · `sleep` · `screenshot` · `color` | Hızlı sistem kontrolleri ve ekrandan piksel HEX/RGB seçici |

---

### Kurulum ve İlk Açılış

#### Windows (10 / 11 x64)
1. [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) sayfasından `EasyDex_0.1.0_x64-setup.exe` paketini indirin.
2. *(İsteğe bağlı)* PowerShell'de SHA-256 özetini doğrulayın:
   ```powershell
   Get-FileHash .\EasyDex_0.1.0_x64-setup.exe -Algorithm SHA256
   ```
3. Kurulumu çalıştırın. Ücretli ticari EV sertifikası bulunmadığı için Windows SmartScreen uyarısı çıkarsa SHA-256 özetini doğruladıktan sonra **Ek bilgi (More info) → Yine de çalıştır (Run anyway)** seçeneğine tıklayın.
4. Her yerden **`Alt + Space`** ile EasyDex'i açıp gizleyebilirsiniz.

#### macOS (Apple Silicon — macOS 13+)

**1. Yöntem — Homebrew Tek Satırda Kurulum (Önerilen):**
```bash
brew tap starrkf/easydex-releases https://github.com/StarrkF/EasyDex-Releases && brew trust starrkf/easydex-releases && brew install --cask easydex && xattr -cr /Applications/EasyDex.app && open -a EasyDex
```
Güncellemek için: `brew upgrade --cask easydex && xattr -cr /Applications/EasyDex.app`

**2. Yöntem — Manuel `.dmg` Kurulumu:**
1. [**Releases**](https://github.com/StarrkF/EasyDex-Releases/releases/latest) sayfasından `EasyDex_0.1.0_aarch64.dmg` paketini indirin.
2. *(İsteğe bağlı)* Terminal'de SHA-256 özetini doğrulayın:
   ```bash
   shasum -a 256 EasyDex_0.1.0_aarch64.dmg
   ```
3. `.dmg` dosyasını açıp **`EasyDex.app`** uygulamasını **`Applications`** klasörüne sürükleyin.
4. İlk açılıştan önce karantina bayrağını kaldırın:
   ```bash
   xattr -cr /Applications/EasyDex.app
   ```
5. **EasyDex**'i başlatın. Uygulama Dock ve `⌘ + Tab` listesini kalabalıklaştırmadan yalnızca Menü Çubuğunda çalışır ve ilk açılışta `⌘ + Space` kısayolunu Spotlight'tan devralmanız için adım adım rehber sunar.

---

### Güncelleme ve Geri Bildirim

- Uygulama içinden **Ayarlar → Hakkında → Güncellemeleri Kontrol Et** butonuyla yeni sürüm olup olmadığını dilediğiniz an kontrol edebilirsiniz.
- Hata bildirimleri ve özellik önerileri için bu depodaki [**Issues**](https://github.com/StarrkF/EasyDex-Releases/issues) sekmesini kullanabilirsiniz.
