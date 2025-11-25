# Task Manager - Aplikasi Manajemen Tugas Sederhana

## 📝 Deskripsi Aplikasi

**Task Manager** adalah aplikasi mobile sederhana berbasis Flutter untuk membantu pengguna mengelola tugas-tugas harian mereka. Aplikasi ini memungkinkan pengguna untuk membuat, melihat, mengedit, dan menghapus tugas dengan antarmuka yang intuitif dan mudah digunakan.

### 🎯 Tujuan Aplikasi
- Membantu pengguna mengorganisir dan melacak tugas-tugas mereka
- Menyediakan antarmuka yang sederhana dan mudah dipahami
- Memungkinkan pengelolaan tugas secara efisien

### ✨ Fitur Utama

1. **Manajemen Tugas Lengkap**
   - Menambah tugas baru dengan judul dan deskripsi
   - Melihat daftar semua tugas
   - Melihat detail lengkap setiap tugas
   - Mengedit informasi tugas
   - Menghapus tugas yang tidak diperlukan

2. **Status Tugas**
   - Menandai tugas sebagai selesai atau belum selesai
   - Indikator visual untuk status tugas
   - Tampilan yang berbeda untuk tugas yang sudah selesai

3. **Informasi Tugas**
   - Timestamp pembuatan tugas
   - Judul dan deskripsi detail
   - Status penyelesaian tugas

## 🏗️ Struktur Aplikasi

### Arsitektur 3 Halaman

#### 1. **Home Page** (`home_page.dart`)
   - **Fungsi**: Halaman utama yang menampilkan daftar semua tugas
   - **Komponen**:
     - AppBar dengan judul "Task Manager"
     - ListView untuk menampilkan tugas dalam bentuk card
     - Checkbox untuk toggle status tugas
     - FloatingActionButton untuk menambah tugas baru
     - Empty state ketika belum ada tugas

#### 2. **Add Task Page** (`add_task_page.dart`)
   - **Fungsi**: Halaman untuk menambahkan tugas baru
   - **Komponen**:
     - Form input untuk judul tugas
     - Form input untuk deskripsi tugas
     - Validasi input (tidak boleh kosong)
     - Tombol "Simpan Tugas"
     - Tombol "Batal"

#### 3. **Task Detail Page** (`task_detail_page.dart`)
   - **Fungsi**: Halaman untuk melihat detail dan mengedit tugas
   - **Komponen**:
     - Status card (selesai/belum selesai)
     - Tampilan/form edit judul dan deskripsi
     - Informasi waktu pembuatan
     - Mode view dan edit
     - Tombol edit, simpan, dan hapus

### Model Data

#### **Task Model** (`task.dart`)
```dart
class Task {
  String id;           // ID unik tugas
  String title;        // Judul tugas
  String description;  // Deskripsi detail tugas
  DateTime createdAt;  // Waktu pembuatan
  bool isCompleted;    // Status penyelesaian
}
```

## 🔄 Workflow Lengkap Aplikasi

### Alur Penggunaan Aplikasi:

```
1. BUKA APLIKASI
   ↓
2. TAMPIL HOME PAGE (daftar tugas)
   ↓
3. USER memilih:
   
   A. MENAMBAH TUGAS BARU
      ↓
      - Tekan tombol (+)
      ↓
      - Navigasi ke ADD TASK PAGE
      ↓
      - Input judul dan deskripsi
      ↓
      - Tekan "Simpan Tugas"
      ↓
      - Kembali ke HOME PAGE (tugas baru muncul)
   
   B. MELIHAT/EDIT TUGAS
      ↓
      - Tap pada tugas di list
      ↓
      - Navigasi ke TASK DETAIL PAGE
      ↓
      - User dapat:
        * Melihat detail tugas
        * Tekan icon edit → Mode Edit
        * Edit judul/deskripsi → Simpan
        * Tekan icon hapus → Konfirmasi → Hapus
        * Kembali ke HOME PAGE
   
   C. TOGGLE STATUS TUGAS
      ↓
      - Tap checkbox pada tugas
      ↓
      - Status berubah (selesai ↔ belum selesai)
      ↓
      - Tampilan tugas berubah (strikethrough jika selesai)
```

## 📊 Use Case Diagram

```
                    ┌──────────────────────────────────┐
                    │      TASK MANAGER SYSTEM         │
                    └──────────────────────────────────┘
                                    │
                                    │
        ┌───────────────────────────┼───────────────────────────┐
        │                           │                           │
        │                           │                           │
    ┌───▼────┐                  ┌───▼────┐                 ┌───▼────┐
    │ User   │                  │ User   │                 │ User   │
    └───┬────┘                  └───┬────┘                 └───┬────┘
        │                           │                           │
        │                           │                           │
        │   ┌───────────────────────┼───────────────────────┐   │
        │   │                       │                       │   │
        ▼   ▼                       ▼                       ▼   ▼
┌──────────────────┐    ┌──────────────────────┐   ┌─────────────────┐
│  Melihat Daftar  │    │   Menambah Tugas     │   │  Melihat Detail │
│      Tugas       │    │        Baru          │   │      Tugas      │
└──────────────────┘    └──────────────────────┘   └─────────────────┘
        │                                                    │
        │                                                    │
        ▼                                                    ▼
┌──────────────────┐                              ┌─────────────────┐
│  Toggle Status   │                              │   Edit Tugas    │
│      Tugas       │                              └─────────────────┘
└──────────────────┘                                       │
                                                           ▼
                                                  ┌─────────────────┐
                                                  │  Hapus Tugas    │
                                                  └─────────────────┘
```

### Deskripsi Use Case:

| Use Case | Aktor | Deskripsi | Pre-condition | Post-condition |
|----------|-------|-----------|---------------|----------------|
| **Melihat Daftar Tugas** | User | User dapat melihat semua tugas yang telah dibuat dalam bentuk list | Aplikasi terbuka | Daftar tugas ditampilkan di layar |
| **Menambah Tugas Baru** | User | User dapat menambahkan tugas baru dengan judul dan deskripsi | User berada di home page | Tugas baru tersimpan dan muncul di daftar |
| **Melihat Detail Tugas** | User | User dapat melihat informasi lengkap dari sebuah tugas | User memilih tugas dari list | Detail tugas ditampilkan di layar baru |
| **Edit Tugas** | User | User dapat mengubah judul dan deskripsi tugas | User berada di halaman detail tugas | Perubahan tersimpan dan ditampilkan |
| **Hapus Tugas** | User | User dapat menghapus tugas yang tidak diperlukan | User berada di halaman detail tugas | Tugas terhapus dari daftar |
| **Toggle Status Tugas** | User | User dapat menandai tugas sebagai selesai atau belum selesai | User berada di home page | Status tugas berubah dengan indikator visual |

## 🎨 Antarmuka Pengguna

### Desain UI:
- **Tema**: Material Design 3 dengan warna biru sebagai warna utama
- **Komponen**: Card, Button, TextField, Checkbox, AppBar, FloatingActionButton
- **Feedback**: SnackBar untuk konfirmasi aksi
- **Dialog**: Konfirmasi penghapusan tugas

### Fitur UX:
- Empty state yang informatif
- Loading indicator untuk operasi asinkron
- Validasi input form
- Visual feedback untuk status tugas (strikethrough, warna berbeda)
- Navigasi yang intuitif dengan back button

## 🛠️ Teknologi yang Digunakan

- **Framework**: Flutter 3.8+
- **Language**: Dart
- **State Management**: setState (StatefulWidget)
- **Navigation**: Navigator push/pop
- **UI Components**: Material Design
- **Package**: intl (untuk format tanggal)

## 📱 Cara Menjalankan Aplikasi

1. Pastikan Flutter sudah terinstall
2. Clone atau download project ini
3. Jalankan `flutter pub get` di terminal
4. Jalankan `flutter run` untuk menjalankan aplikasi
5. Pilih device/emulator yang ingin digunakan

## 🔮 Pengembangan Selanjutnya (Future Enhancement)

- Penyimpanan data persistent (SharedPreferences/SQLite)
- Kategori tugas
- Prioritas tugas (high, medium, low)
- Due date dan reminder
- Search dan filter tugas
- Dark mode
- Animasi transisi
- Export/import data

---

**Dibuat dengan**: Flutter & Dart  
**Versi**: 1.0.0  
**Tanggal**: November 2025
