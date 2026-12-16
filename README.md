# Super Robo Bros

Platformer 2D ala Mario Bros untuk Android, dibuat dengan **Godot 4.7**.

Dibuat oleh **Reffki Andrea Pratama** ([@ReffkiAndreaPratama](https://github.com/ReffkiAndreaPratama)).

Proyek ini **tidak dibuat dari nol**: basisnya adalah demo resmi
[2D Platformer](https://github.com/godotengine/godot-demo-projects/tree/master/2d/platformer)
dari Godot Engine (lisensi MIT), lalu dimodifikasi menjadi game Android yang bisa dimainkan.

## Fitur

- Kontrol sentuh untuk Android (kiri, kanan, lompat, tembak) yang otomatis menyesuaikan ukuran layar.
- 3 nyawa (hati) dengan efek kebal sementara setelah kena musuh.
- Bisa menginjak musuh dari atas ala Mario Bros, atau menembaknya.
- Respawn otomatis di titik awal kalau nyawa habis.
- Koin, platform bergerak, musuh, parallax background, musik, dan efek suara dari demo asli.
- Goal flag di ujung kanan level: sentuh untuk menang.
- HUD: koin, hati, tombol pause, dan layar "LEVEL CLEAR!".
- Main menu dengan tombol Main dan Keluar.
- Orientasi landscape (sensor), renderer Compatibility (OpenGL ES) supaya ringan di HP.

## Kontrol

| Aksi       | Sentuh (Android) | Keyboard        |
|------------|------------------|-----------------|
| Kiri       | tombol panah kiri| `A` / panah kiri|
| Kanan      | tombol panah kanan| `D` / panah kanan|
| Lompat     | tombol lompat    | `W` / `Space` / panah atas |
| Tembak     | tombol tembak    | `Z`             |
| Pause      | tombol `II`      | `Esc`           |
| Fullscreen | -                | `F11`           |

## Menjalankan

```powershell
# buka editor
godot --path super-robo-bros

# atau langsung jalankan
godot --path super-robo-bros
```

Atau buka folder ini dari Godot Project Manager.

## Export APK Android

Proyek sudah punya preset export **Android** (`export_presets.cfg`).

Kebutuhan:

1. Android SDK (`platform-tools`, `build-tools`, `platforms`) dan JDK 17
   -> atur path-nya di Godot: *Editor Settings > Export > Android*.
2. Export template Godot 4.7 untuk Android (sudah termasuk `android_debug.apk`).
3. Debug keystore (`~/.android/debug.keystore`) atau keystore release milik sendiri.

Lalu:

```powershell
godot --headless --path super-robo-bros --export-debug "Android" build\super-robo-bros.apk
```

Hasil build ada di `build/super-robo-bros.apk`, tinggal dipasang ke HP
(aktifkan "Install unknown apps") atau lewat `adb install`.

> Nama paket saat ini `io.github.reffkiandreapratama.superrobobros` -- ganti di preset export
> kalau mau upload ke Play Store.

## Struktur

- `main_menu.tscn` - menu utama (scene utama).
- `game_singleplayer.tscn` - level + pemain + HUD.
- `level/` - level, tileset, koin, goal flag, background.
- `player/` - controller pemain, gun, animasi, kontrol sentuh.
- `enemy/` - musuh.
- `gui/` - HUD, pause menu, tema, tombol sentuh.

## Kredit / Lisensi

- Basis: **2D Platformer demo** oleh Godot Engine contributors (MIT).
- Musik: **"Pompy"** oleh Hubert Lamontagne (madbr) -- https://soundcloud.com/madbr/pompy
- Font & ikon tombol: **Kenney** (CC0).
- Modifikasi (kontrol sentuh, HUD, nyawa, stomp, goal, menu): Super Robo Bros.

Lihat `LICENSE` untuk detail lisensi.
