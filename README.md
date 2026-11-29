<div align="center">

# ❄️ CachyOS Hyprland Rice

**Konfigurasi desktop Hyprland berbasis Lua yang ringan, minimalis, dan taktikal di atas CachyOS.**

[![OS](https://img.shields.io/badge/OS-CachyOS-00AAFF?style=for-the-badge&logo=archlinux&logoColor=white)](https://cachyos.org/)
[![WM](https://img.shields.io/badge/WM-Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)](https://hyprland.org/)
[![Shell](https://img.shields.io/badge/Shell-Fish-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://fishshell.com/)
[![Login](https://img.shields.io/badge/SDDM-SilentSDDM-89B4FA?style=for-the-badge&logo=linux&logoColor=black)](https://github.com/uiriansan/SilentSDDM)

*Dioptimalkan untuk performa responsif pada perangkat **ASUS E410KA** (Intel Pentium, 4 GB RAM).*

</div>

---

## 📸 Showcase & Preview

<p align="center">
  <img src="assets/utama.png" alt="Main Desktop" width="100%" />
</p>

| 🎵 Music & Visualizer (`ncmpcpp` + `cava`) | 🖥️ System & File Manager (`btop` + `yazi`) |
| :---: | :---: |
| ![Music Preview](assets/musik.png) | ![Yazi & Btop Preview](assets/yazi-btop.png) |

---

## ⚙️ Spesifikasi & Komponen

| Komponen | Paket / Alat | Keterangan |
| :--- | :--- | :--- |
| **Distro** | CachyOS | Arch-based dengan kernel & repositori teroptimasi |
| **Window Manager** | Hyprland | Konfigurasi modular berbasis Lua (`hyprland.lua`) |
| **Status Bar** | Waybar | Layout minimalis transparan dengan indikator sistem |
| **Wallpaper** | `awww` | Daemon wallpaper ringan (`AR15.png`) |
| **Lockscreen** | `hyprlock` + `hypridle` | Latar `UMP.png` & profil Kazuha |
| **Display Manager** | [SilentSDDM](https://github.com/uiriansan/SilentSDDM) | Tema *frosted glass* oleh `uiriansan` |
| **Clipboard** | `cliphist` + `wl-paste` | Riwayat salinan teks & gambar di Wayland |

---

## 🛠️ Tools & Aplikasi Harian

- **Terminal & Shell:** Kitty + Fish Shell
- **TUI Utilities:** `yazi` (file manager), `btop` (resource monitor), `ncmpcpp` & `cava` (audio visualizer)
- **Code Editor:** Zed & VS Code
- **Web Browser:** Zen Browser
- **GUI File Manager & Cloud:** Thunar + `rclone` (auto-mount Google Drive)

---

## ⌨️ Pintasan Utama (Keybindings)

| Shortcut | Fungsi |
| :--- | :--- |
| `Super + Enter` | Buka Terminal |
| `Super + Space` | Buka App Launcher (Rofi) |
| `Super + V` | Toggle mode *Floating* (mengambang) |
| `Super + Klik Kanan` | Ubah ukuran jendela (*Resize*) |
| `Super + Klik Kiri` | Geser posisi jendela (*Move*) |
| `Super + H` | Sembunyikan jendela ke *scratchpad* (`minimized`) |
| `Super + Shift + H` | Tampilkan / tutup laci `minimized` |
| `Super + M` | Buka pemutar musik (`ncmpcpp` + `cava`) |
| `Super + Shift + S` | Screenshot area pilihan ke `~/Pictures/Screenshots` + Clipboard |
| `Super + Escape` | Buka Power Menu (Lock, Logout, Reboot, Shutdown) |

---

## 📂 Struktur Repositori

```text
cachyos-hyprland-rice/
├── .config/
│   ├── fish/          # Konfigurasi & alias Fish shell
│   ├── hypr/          # hyprland.lua, modul konfigurasi, & hyprlock
│   └── waybar/        # Konfigurasi modul & styling CSS Waybar
├── assets/            # Tangkapan layar preview (utama, musik, yazi-btop)
├── wallpapers/        # Koleksi wallpaper (AR15.png & UMP.png)
└── README.md
```

---

## 🙏 Kredit

- **SDDM Frosted Glass Theme:** [SilentSDDM](https://github.com/uiriansan/SilentSDDM) oleh `uiriansan`
