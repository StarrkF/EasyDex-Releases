# EasyDex Security & Binary Verification

**[English](#english) · [Türkçe](#türkçe)**

---

<a id="english"></a>

## English

EasyDex is distributed as precompiled binaries through [StarrkF/EasyDex-Releases](https://github.com/StarrkF/EasyDex-Releases). Because the source repository is private, every public release ships with verifiable cryptographic build provenance, SHA-256 checksums, and automated CI security gate results.

### 1. Local Data Residency & Zero Telemetry

- **No account, no analytics:** EasyDex requires no login and includes zero telemetry, crash-reporting, or analytics SDKs.
- **Local storage only:** Settings, snippets, quick links, quick notes, recency weights, and file index caches stay in a single local SQLite WAL database:
  - **Windows:** `%APPDATA%\com.easydex.desktop\easydex.db`
  - **macOS:** `~/Library/Application Support/com.easydex.desktop/easydex.db`
- **Clipboard images:** Stored locally under `clipboard_images/` inside the same OS application data directory and deleted from disk whenever you remove an entry or clear unpinned clipboard history.

### 2. Strict Content Security Policy (CSP) & Network Allowlist

EasyDex enforces a strict WebView Content Security Policy (`default-src 'self' ipc: http://ipc.localhost`). Background network traffic is **zero**. Outbound HTTPS connections are restricted by CSP `connect-src` to three explicit hosts, each triggered only by direct user action:

| Host | When Contacted | Data Sent |
|---|---|---|
| `api.mymemory.translated.net` | Only when you type `tr <text>` or `en <text>` in search | The query phrase you typed for translation |
| `speed.cloudflare.com` | Only when you click **Start Speed Test** in the Network module | Ephemeral byte payload in RAM (zero disk writes) |
| `api.github.com` | Only when you click **Check for Updates** in Settings → About | Standard `GET /repos/StarrkF/EasyDex-Releases/releases/latest` |

All other features (application/file search, Quick Look for PDF/Office/archives/code, Image Optimizer, Archive Manager, QR Code Generator, Calculator, Converters, UUID/Password/SHA-256/Base64/JSON tools, System Monitor, and Clipboard History) run **100% offline**.

### 3. Clipboard & Secret Protection

- **Automatic secret filtering:** Before writing any copied text to SQLite, EasyDex inspects the payload against secret patterns (`ghp_*`, `github_pat_*`, `sk-*`, `AKIA*`, `Bearer ` tokens, 3-part JWTs, PEM/SSH private keys, and high-entropy secret assignments). Matching strings are dropped and never written to disk or logs.
- **Ephemeral password generator:** Passwords created via `pass` or `pass 20` are generated with OS CSPRNG (`getrandom`) and written straight to the operating system clipboard while bypassing EasyDex's own clipboard history and query history.
- **Retention bounds:** Unpinned clipboard items cap at 500 entries and expire automatically after 30 days. Individual text payloads above 16 KB are ignored.

### 4. Execution, Memory & Filesystem Safeguards

- **No shell evaluation:** User search queries and arguments are never passed to `cmd.exe /c`, `powershell -Command`, `sh -c`, `eval()`, or `new Function()`.
- **Allowlisted targets:**
  - Web links only accept `http://` and `https://` URLs free of control characters.
  - Files and applications must exist in the verified `IndexCache` before opening, renaming, or deleting. Root drives and the user home directory are explicitly blocked from deletion.
  - OS Settings commands validate against a compile-time static allowlist of 32 `ms-settings:*` (Windows) and `x-apple.systempreferences:*` (macOS) URIs.
- **Archive & media bounds:**
  - The built-in `.zip` / `.7z` / `.tar.gz` engine rejects symlinks, sanitizes relative paths against Zip-Slip (`../` traversal), and aborts extraction if decompressed output exceeds **1 GB** or **5,000 files** (Zip-Bomb protection).
  - The local Image Optimizer enforces a **25 MB** input/output cap to prevent memory exhaustion.

### 5. Automated CI Security Checks

Every release tag goes through an automated GitHub Actions security gate before installers are published:

1. **Zero `unsafe` Rust verification** across application modules (`core/`, `commands/`, `providers/`, `search/`, `storage/`) — OS FFI calls are isolated exclusively inside `platform/windows.rs`.
2. **Zero dynamic JS code execution check** (`eval` / `new Function` scan across `src/`).
3. **RustSec dependency audit (`cargo audit`)** against `src-tauri/Cargo.lock` for known Rust advisories.
4. **Automated unit test suite** covering converters, math parser, dev tools, QR encoder, shortcut conflict detector, and search engine.

### 6. How to Verify Your Download

Every GitHub Release includes `SHA256SUMS.txt` and a cryptographic **GitHub Build Provenance Attestation** (Sigstore OIDC), proving the binary was compiled directly on GitHub-hosted runners without local tampering.

#### A. Verify SHA-256 Checksum

**Windows (PowerShell):**
```powershell
Get-FileHash .\EasyDex_0.1.0_x64-setup.exe -Algorithm SHA256
```

**macOS (Terminal):**
```bash
shasum -a 256 EasyDex_0.1.0_aarch64.dmg
```

Compare the printed hash with the value listed in `SHA256SUMS.txt` on the Release page.

#### B. Verify GitHub Build Provenance (Optional, via GitHub CLI)

```bash
gh attestation verify EasyDex_0.1.0_x64-setup.exe --owner StarrkF
# or on macOS:
gh attestation verify EasyDex_0.1.0_aarch64.dmg --owner StarrkF
```

A passing check confirms the binary's exact SHA-256 digest was signed by GitHub Actions during the build workflow.

#### C. Note on Windows SmartScreen & macOS Gatekeeper

Independent builds distributed without a paid EV/Apple Developer code-signing certificate trigger an initial OS prompt on first install:
- **Windows:** Click **More info → Run anyway** after verifying the SHA-256 hash above.
- **macOS:** Drag `EasyDex.app` to `Applications`, then run `xattr -cr /Applications/EasyDex.app` (or right-click → **Open**).

### 7. Reporting a Vulnerability

If you discover a security issue in EasyDex, please open an issue labeled `security` (without posting exploit payloads targeting third parties) at [github.com/StarrkF/EasyDex-Releases/issues](https://github.com/StarrkF/EasyDex-Releases/issues) or use GitHub's **Report a vulnerability** tab on the repository. Reports are reviewed within 72 hours.

---

<a id="türkçe"></a>

## Türkçe

EasyDex, derlenmiş kurulum paketleri olarak [StarrkF/EasyDex-Releases](https://github.com/StarrkF/EasyDex-Releases) üzerinden dağıtılır. Kaynak kod deposu kapalı olduğundan, yayınlanan her sürüm kriptografik GitHub derleme kanıtı (Build Provenance), `SHA256SUMS.txt` özet dosyası ve otomatik CI güvenlik kontrol çıktılarıyla birlikte sunulur.

### 1. Yerel Veri Saklama ve Sıfır Telemetri

- **Hesap zorunluluğu ve izleme yok:** EasyDex kullanıcı hesabı istemez; içinde analitik, telemetri veya hata izleme SDK'sı bulunmaz.
- **Veriler yalnızca cihazınızda tutulur:** Ayarlar, hazır metinler (snippets), hızlı bağlantılar, hızlı notlar, kullanım sıklığı ve dosya indeks önbelleği tek bir yerel SQLite (WAL) veritabanında saklanır:
  - **Windows:** `%APPDATA%\com.easydex.desktop\easydex.db`
  - **macOS:** `~/Library/Application Support/com.easydex.desktop/easydex.db`
- **Pano görselleri:** Aynı uygulama veri klasörü altındaki `clipboard_images/` dizinine PNG olarak kaydedilir; kaydı sildiğinizde veya panoyu temizlediğinizde diskten de silinir.

### 2. Sıkı Content Security Policy (CSP) ve Ağ İzin Listesi

EasyDex arka planda hiçbir sunucuya bağlanmaz. WebView katmanındaki CSP (`connect-src`) dış ağ erişimini yalnızca **kullanıcı kendi eliyle tetiklediğinde çalışan** şu 3 adresle sınırlar:

| Adres | Ne Zaman Bağlanır? | Gönderilen Veri |
|---|---|---|
| `api.mymemory.translated.net` | Arama çubuğuna `tr <metin>` veya `en <metin>` yazdığınızda | Yalnızca çevrilmesini istediğiniz metin |
| `speed.cloudflare.com` | Ağ modülünde **Hız Testini Başlat** butonuna bastığınızda | Disk yazımı olmadan bellekte geçici hız testi verisi |
| `api.github.com` | Ayarlar → Hakkında altında **Güncellemeleri Kontrol Et** dediğinizde | `GET /repos/StarrkF/EasyDex-Releases/releases/latest` |

Diğer tüm modüller (uygulama ve dosya arama, Office/PDF/arşiv/kod Quick Look önizleme, Görsel Dönüştürücü, Arşiv Yöneticisi, QR Kod Üretici, Hesap Makinesi, birim/renk/hash dönüştürücüler, Port Avcısı, Sistem İzleyici ve Pano Geçmişi) **%100 çevrimdışı** çalışır.

### 3. Pano ve Hassas Veri Koruması

- **Otomatik sır (secret) filtresi:** Kopyalanan metinler SQLite'a yazılmadan önce API anahtarları ve kimlik belirteçlerine karşı taranır (`ghp_*`, `github_pat_*`, `sk-*`, `AKIA*`, `Bearer ` token'ları, JWT dizeleri, PEM/SSH özel anahtarları). Eşleşen içerikler veritabanına veya loglara kaydedilmez.
- **İz bırakmayan parola üretici:** `pass` veya `pass 20` komutuyla üretilen parolalar işletim sistemi CSPRNG kaynağıyla (`getrandom`) oluşturulur; EasyDex pano geçmişine ve arama geçmişine uğramadan doğrudan sistem panosuna kopyalanır.
- **Saklama sınırları:** Sabitlenmemiş pano kayıtları en fazla 500 öğeyle sınırlıdır ve 30 gün sonunda otomatik silinir. 16 KB üzerindeki metin blokları yok sayılır.

### 4. Çalıştırma, Bellek ve Dosya Sistemi Güvenliği

- **Kabuk (shell) çalıştırması yok:** Kullanıcı girdileri hiçbir zaman `cmd.exe /c`, `powershell -Command`, `sh -c`, `eval()` veya `new Function()` içine verilmez.
- **Doğrulanmış hedefler:**
  - Web bağlantıları yalnızca kontrol karakteri içermeyen `http://` ve `https://` adreslerini kabul eder.
  - Dosya açma, yeniden adlandırma ve silme komutları yalnızca EasyDex indeksinde doğrulanmış yollarda çalışır; kök sürücüler ve kullanıcı ana klasörü silmeye karşı korumalıdır.
  - İşletim sistemi ayarları araması, derleme zamanında sabitlenmiş 32 adet `ms-settings:*` (Windows) ve `x-apple.systempreferences:*` (macOS) adresinden başkasını açmaz.
- **Arşiv ve görsel sınırları:**
  - Yerleşik `.zip` / `.7z` / `.tar.gz` motoru sembolik linkleri reddeder, `../` dizin kaçışlarını (Zip-Slip) temizler ve açılan toplam boyut **1 GB** veya **5.000 dosya** sınırını aşarsa işlemi durdurur (Zip-Bomb koruması).
  - Görsel Dönüştürücü bellek taşmasını önlemek için **25 MB** dosya boyutu sınırı uygular.

### 5. İndirdiğiniz Paketi Doğrulama

Her sürümde `SHA256SUMS.txt` özeti ve paketin doğrudan GitHub sunucularında el değmeden derlendiğini kanıtlayan **GitHub Build Provenance Attestation** kaydı yer alır.

#### A. SHA-256 Özeti Doğrulama

**Windows (PowerShell):**
```powershell
Get-FileHash .\EasyDex_0.1.0_x64-setup.exe -Algorithm SHA256
```

**macOS (Terminal):**
```bash
shasum -a 256 EasyDex_0.1.0_aarch64.dmg
```

Çıkan değeri Release sayfasındaki `SHA256SUMS.txt` dosyasıyla karşılaştırabilirsiniz.

#### B. GitHub Derleme Kanıtı (Build Provenance) Doğrulama

```bash
gh attestation verify EasyDex_0.1.0_x64-setup.exe --owner StarrkF
# veya macOS için:
gh attestation verify EasyDex_0.1.0_aarch64.dmg --owner StarrkF
```

#### C. Windows SmartScreen ve macOS Gatekeeper Notu

Ücretli kurumsal kod imzalama sertifikası kullanmayan bağımsız masaüstü uygulamalarında ilk kurulumda işletim sistemi onayı çıkar:
- **Windows:** SHA-256 değerini doğruladıktan sonra **Ek bilgi (More info) → Yine de çalıştır (Run anyway)** seçeneğine tıklayın.
- **macOS:** `EasyDex.app` paketini `Applications` klasörüne sürükledikten sonra Terminal'de `xattr -cr /Applications/EasyDex.app` komutunu çalıştırın (veya sağ tık → **Aç**).

### 6. Güvenlik Bildirimi

Bir güvenlik açığı tespit ederseniz [github.com/StarrkF/EasyDex-Releases/issues](https://github.com/StarrkF/EasyDex-Releases/issues) üzerinden `security` etiketiyle veya GitHub **Report a vulnerability** sekmesinden bildirebilirsiniz. Bildirimler 72 saat içinde incelenir.
