# 📱 MyPorto — Flutter Portfolio App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Material3](https://img.shields.io/badge/Material_3-757575?style=for-the-badge&logo=material-design&logoColor=white)

**Aplikasi portfolio mobile berbasis Flutter sebagai hasil praktikum Pemrograman Aplikasi Bergerak.**

*Muhammad Dzikri Sagara — NPM: 20241320004*  
*Sistem Informasi · Universitas Kebangsaan Republik Indonesia (UKRI)*

</div>

---

## ✨ Fitur Utama

- 🌗 **Dark / Light Mode** — Toggle tema dari AppBar manapun, berlaku global ke seluruh halaman
- 🎨 **Gradient UI** — Warna konsisten berbasis gradient `Indigo → Violet` dengan aksen warna unik per komponen
- 📱 **iOS-style Design** — Layout dan interaksi bergaya iOS menggunakan Material 3
- ⚡ **Animasi Halus** — Scale animation, ShaderMask gradient text, AnimatedContainer di setiap halaman

---

## 📸 Screenshots

### 🏠 Dashboard

<p align="center">
  <img src="screenshots/dashboard_light.png" width="220" alt="Dashboard Light"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/dashboard_dark.png" width="220" alt="Dashboard Dark"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/dashboard_visited.png" width="220" alt="Dashboard Visited"/>
</p>
<p align="center">
  <em>Light Mode &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Dark Mode &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Visited State</em>
</p>

---

### 🔢 Counter

<p align="center">
  <img src="screenshots/counter.png" width="220" alt="Counter"/>
</p>
<p align="center">
  <em>Counter dengan gradient ring & animasi skala</em>
</p>

---

### 🗂️ Widget Bertingkat

<p align="center">
  <img src="screenshots/widget_dark.png" width="220" alt="Widget Bertingkat Dark"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/widget_light.png" width="220" alt="Widget Bertingkat Light"/>
</p>
<p align="center">
  <em>Dark Mode &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Light Mode</em>
</p>

---

### ✏️ User Input

<p align="center">
  <img src="screenshots/user_input.png" width="220" alt="User Input"/>
</p>
<p align="center">
  <em>Input real-time dengan statistik karakter, kata & kalimat</em>
</p>

---

### 📋 Dynamic List

<p align="center">
  <img src="screenshots/dynamic_list.png" width="220" alt="Dynamic List"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/dynamic_add.png" width="220" alt="Tambah Item"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/dynamic_swipe.png" width="220" alt="Swipe to Delete"/>
</p>
<p align="center">
  <em>Default List &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Tambah Item &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Swipe to Delete</em>
</p>

---

### 🧭 Navigasi Sederhana

<p align="center">
  <img src="screenshots/navigasi.png" width="220" alt="Navigasi Sederhana"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/navigasi_tap.png" width="220" alt="Navigasi Tap"/>
</p>
<p align="center">
  <em>Grid kategori wisata dengan gradient unik per card &nbsp;&nbsp;&nbsp; Tap state untuk detail</em>
</p>

---

### 🔲 Grid View

<p align="center">
  <img src="screenshots/grid_view.png" width="220" alt="Grid View"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/grid_press1.png" width="220" alt="Grid Pressed 1"/>
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/grid_press2.png" width="220" alt="Grid Pressed 2"/>
</p>
<p align="center">
  <em>Default &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Press State (Home) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Press State (Search)</em>
</p>

---

### 👤 Tentang Saya

<p align="center">
  <img src="screenshots/tentang_saya.png" width="220" alt="Tentang Saya"/>
</p>
<p align="center">
  <em>Profil dengan gradient ring avatar, skill badges, dan social links</em>
</p>

---

## 🗂️ Halaman & Fitur

| # | Halaman | Deskripsi |
|---|---------|-----------|
| 1 | **Dashboard** | Halaman utama dengan hero card, daftar menu, dan indikator halaman yang sudah dikunjungi |
| 2 | **Counter** | Counter interaktif dengan tombol +/−/reset, animasi skala, dan warna dinamis |
| 3 | **Widget Bertingkat** | Contoh nested widget: gambar, badge, chip, dan mini card bertingkat |
| 4 | **User Input** | Input teks real-time dengan statistik karakter, kata, dan kalimat |
| 5 | **Dynamic List** | List dinamis dengan tambah item, swipe-to-delete, dan empty state |
| 6 | **Navigasi Sederhana** | Grid kategori wisata dengan navigasi ke halaman detail |
| 7 | **Grid View** | Grid 3 kolom dengan press animation dan gradient per item |
| 8 | **Tentang Saya** | Profil mahasiswa, informasi akademik, skill badges, dan social links |

---

## 🛠️ Tech Stack

- **Framework:** Flutter (Material 3)
- **Language:** Dart
- **Package:** [`url_launcher`](https://pub.dev/packages/url_launcher)
- **Theming:** `ValueNotifier<ThemeMode>` — global state tanpa state management library
- **UI Effects:** `ShaderMask`, `LinearGradient`, `SweepGradient`, `AnimationController`

---

## 🚀 Cara Menjalankan

### Prasyarat
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code dengan Flutter extension

### Langkah-langkah

```bash
# 1. Clone repository
git clone https://github.com/dzikri15/myporto.git
cd myporto

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

### Tambahkan asset foto profil

Letakkan foto profil di `assets/Saya.jpeg`, lalu pastikan `pubspec.yaml` sudah menyertakan:

```yaml
flutter:
  assets:
    - assets/Saya.jpeg
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  url_launcher: ^6.2.5
```

---

## 📁 Struktur Proyek

```
lib/
└── main.dart          # Seluruh kode aplikasi (single-file architecture)

assets/
└── Saya.jpeg          # Foto profil

screenshots/           # Screenshot semua halaman
├── dashboard_light.png
├── dashboard_dark.png
├── counter.png
├── widget_dark.png
├── widget_light.png
├── user_input.png
├── dynamic_list.png
├── navigasi.png
├── navigasi_tap.png
├── grid_view.png
└── tentang_saya.png
```

---

## 👤 Tentang Pengembang

**Muhammad Dzikri Sagara**  
Mahasiswa Sistem Informasi UKRI yang passionate di bidang teknologi dan pengembangan aplikasi mobile.

- 🏫 Universitas Kebangsaan Republik Indonesia (UKRI)
- 📚 Program Studi: Sistem Informasi — Kelas Reguler A
- 💻 Skills: Flutter · Dart · Laravel · MySQL · REST API · Docker · Git · UI/UX

[![GitHub](https://img.shields.io/badge/GitHub-dzikri15-181717?style=flat-square&logo=github)](https://github.com/dzikri15)

---

<div align="center">
  <sub>Dibuat dengan ❤️ menggunakan Flutter · Praktikum Pemrograman Aplikasi Bergerak</sub>
</div>
