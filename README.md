# CachyOS Hyprland Rice

Konfigurasi pribadi **Hyprland** di **CachyOS**, dioptimalkan agar ringan untuk spesifikasi **ASUS E410KA** (Intel Pentium, 4 GB RAM).

## Spesifikasi & Komponen Utama

- **OS:** CachyOS (Arch-based)
- **Window Manager:** Hyprland (Konfigurasi modular berbasis Lua)
- **Status Bar:** Waybar
- **Wallpaper Daemon:** `awww` (`AR15.png`)
- **Screen Locker:** `hyprlock` (`UMP.png` & profil Kazuha) + `hypridle`
- **Display Manager (SDDM):** [SilentSDDM](https://github.com/uiriansan/SilentSDDM) oleh `uiriansan` (tema *frosted glass*)
- **Clipboard Manager:** `cliphist` + `wl-paste`

## Tools & Aplikasi yang Digunakan

- **Shell & Terminal:** Fish Shell
- **Code Editor:** Zed & VS Code
- **Web Browser:** Zen Browser
- **File Manager & Cloud Sync:** Thunar + `rclone`
- **Version Control:** Git (autentikasi SSH)

## Struktur Repositori

```text
├── .config/
│   ├── fish/          # Konfigurasi Fish shell
│   ├── hypr/          # Konfigurasi utama Hyprland, modules (.lua), & hyprlock
│   └── waybar/        # Layout & styling status bar Waybar
├── wallpapers/        # Koleksi wallpaper (AR15.png & UMP.png)
└── README.md
```

## Kredit

- Tema SDDM *frosted glass*: **[SilentSDDM](https://github.com/uiriansan/SilentSDDM)**
