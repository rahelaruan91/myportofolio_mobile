[![CI](https://github.com/rahelaruan91/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/rahelaruan91/myportofolio_mobile/actions/workflows/main.yaml)

## Tugas 7

1. **Apa itu widget tree dan bagaimana hubungan parent-child bekerja?**  
   Widget tree adalah susunan widget bertingkat yang membentuk tampilan aplikasi.
   Pada proyek ini, `MaterialApp` menjadi root yang menampung `MyHomePage`.
   `MyHomePage` membangun `Scaffold`, lalu `Scaffold` menampung `AppBar` dan konten
   halaman. Widget parent menentukan tata letak dan menampung widget child; misalnya,
   `Row` menata beberapa `InfoCard` secara horizontal.

2. **Widget apa saja yang digunakan dan apa fungsinya?**  
   `MaterialApp` menyediakan kerangka aplikasi dan tema. `Scaffold` menyediakan
   struktur halaman, sedangkan `AppBar` menampilkan bilah atas. `SafeArea`,
   `Center`, `ConstrainedBox`, dan `SingleChildScrollView` membantu menjaga konten
   tetap aman, terpusat, dan dapat digulir. `Column`, `Row`, dan `GridView.count`
   menyusun konten. `Card`, `Material`, `InkWell`, `Icon`, `Text`, `Padding`, dan
   `SizedBox` membentuk kartu, efek sentuh, ikon, teks, serta jarak. `InfoCard`
   dan `ItemCard` adalah widget khusus yang dapat digunakan kembali.
   `ScaffoldMessenger` dan `SnackBar` menampilkan umpan balik setelah menu ditekan.
   `ItemHomepage` adalah model data untuk menyimpan nama, ikon, dan warna menu.

3. **Apa fungsi MaterialApp dan mengapa umum digunakan sebagai root widget?**  
   `MaterialApp` menyiapkan fitur dasar aplikasi bergaya Material, seperti tema,
   navigasi, dan konfigurasi halaman. Widget ini biasa menjadi root karena widget
   di bawahnya dapat menggunakan konfigurasi tersebut melalui `BuildContext`.

4. **Apa perbedaan StatelessWidget dan StatefulWidget? Kapan memilihnya?**  
   `StatelessWidget` cocok untuk tampilan yang tidak menyimpan perubahan state
   internal, seperti `MyHomePage`, `InfoCard`, dan `ItemCard` pada proyek ini.
   `StatefulWidget` digunakan ketika tampilan perlu diperbarui berdasarkan state
   yang berubah, misalnya nilai formulir atau daftar yang bertambah setelah aksi
   pengguna.

5. **Apa itu BuildContext dan mengapa penting?**  
   `BuildContext` menunjukkan posisi sebuah widget di dalam widget tree. Dari
   `build`, context dapat digunakan untuk mengambil konfigurasi dari ancestor,
   seperti warna melalui `Theme.of(context)` atau menampilkan SnackBar melalui
   `ScaffoldMessenger.of(context)`.

6. **Apa perbedaan hot reload dan hot restart?**  
   Hot reload menerapkan perubahan kode saat pengembangan sambil mempertahankan
   state aplikasi yang sedang berjalan. Hot restart menjalankan ulang aplikasi
   dari awal dan mengatur ulang state. Restart penuh diperlukan untuk perubahan
   yang tidak dapat diterapkan lewat hot reload, seperti perubahan konfigurasi
   native atau dependensi proyek.

## Penggunaan AI untuk Tugas 7

- **Alat:** ChatGPT/Codex.
- **Cara menggunakan:** Saya memberikan folder tugas sebagai konteks sebelum memberikan pertanyaan lanjutan.
- **Bagian yang dibantu:** Pemetaan requirement dan penyesuaian icon pada tiap action card.
- **Batasan dan pemeriksaan:** Saran AI tetap perlu dicocokkan dengan brief dan
  dijalankan di proyek. Saya memeriksa tampilan kartu pada layar sempit dan menjalankan
  `flutter analyze`.
- **Perubahan manual:** Saya meninjau dan mengikuti saran maupun penilaian
   dari AI pada aspek kerapihan kode dan penyesuaian icon pada tiap action card.


## Tugas 8

1. `Navigator.push()` menambahkan halaman Experience ke atas stack, sehingga tombol Back kembali ke halaman sebelumnya. `Navigator.pushReplacement()` mengganti halaman saat ini; pada form, opsi Home menggunakannya untuk kembali ke halaman utama. `Navigator.pop()` menutup dialog ringkasan dan mengembalikan pengguna ke form.

2. `Scaffold` menjaga struktur halaman yang konsisten melalui `AppBar`, `Drawer`, dan body. Form memakai drawer yang sama dengan halaman utama, sedangkan warna indigo menyamakan tampilannya dengan aplikasi.

3. Form disusun vertikal dengan `Column`, jarak melalui `SizedBox` dan padding, lalu dibungkus `SingleChildScrollView`. Pengguna dapat menggulir form ketika layar sempit atau keyboard mengambil ruang layar, termasuk untuk menjangkau tombol Simpan.

4. `GlobalKey<FormState>` memberi akses ke state form. Saat Simpan ditekan, `validate()` menjalankan validator setiap field. Judul dan deskripsi kosong atau berisi spasi ditolak, judul dibatasi 255 karakter, dan kategori wajib dipilih. `TextFormField` cocok untuk teks, `DropdownButtonFormField` membatasi pilihan kategori, sedangkan `showDatePicker()` memastikan tanggal yang dipilih berbentuk tanggal yang valid.

### Penggunaan AI untuk Tugas 8

- **Alat:** ChatGPT/Codex.
- **Strategi prompting:** Saya mencoba menulis kode berdasarkan referensi dari tutorial untuk bagian Experience, dan setelah itu saya kirim hasil yang sebisa saya buat kepada AI untuk dicek dan diperbaiki pada bagian yang salah. Tidak lupa saya memintanya menjelaskan kode yang AI sarankan juga. Setelah memahaminya, saya baru melengkapi kode original saya di VSCode.
- **Bagian yang dibantu AI:** Rancangan halaman Experience, validator untuk field yang dibuat, date picker, serta pada saat debugging.
- **Batasan dan pemeriksaan:** AI tidak menjalankan aplikasi di perangkat saya. Saya mencocokkan field dengan model Experience dan brief, menjalankan `flutter analyze`, lalu mencoba validasi, dialog, drawer, dan tampilan layar sempit secara manual.
- **Perubahan manual:** Saya meninjau kode terhadap struktur proyek, mempertahankan bagian Experience dari model yang saya buat pada versi website, dan menambahkan status “Masih berlangsung” serta kontrol hapus tanggal selesai.

### Tugas 9

1. `@JsonSerializable(fieldRename: FieldRename.snake)` memetakan nama properti Dart ke nama JSON DRF seperti `categoryLabel` ke `category_label`. `@JsonKey(includeToJson: false)` mencegah ID buatan server ikut terkirim saat POST. Dengan demikian, POST tidak mengirim ID palsu yang dapat bertentangan dengan ID UUID dari Django.

2. Future diinisialisasi dalam `initState()` supaya rebuild UI tidak mengirim permintaan GET berulang. `ApiException` membawa status HTTP, sehingga layar dapat membedakan sesi kedaluwarsa (401), izin ditolak (403), dan kegagalan lain; `null` akan menyembunyikan penyebab kegagalannya.

3. `SessionAuthentication` memakai session cookie dan CSRF, cocok untuk halaman web Django. Aplikasi Flutter menggunakan `TokenAuthentication` melalui header `Authorization`, sehingga tidak bergantung pada cookie browser. Backend tetap mendukung SessionAuthentication karena situs portofolio web masih menggunakannya.

4. Job `build` menjalankan code generation, format, analyzer, dan pemeriksaan test melalui `very_good_workflows`. Job `build_apk` menunggu `build` lulus, membuat APK release, lalu mengunggah artefak `app-release-apk`. File `.g.dart` diabaikan Git karena dihasilkan otomatis; CI menjalankan generator sebelum analisis dan build.

#### Penggunaan AI untuk Tugas 9

- Alat: Codex (GPT-6).
- Strategi: Saya mencoba mengerjakan sesuai tutorial ke-10 sejauh yang saya bisa, jika sudah buntu, saya meminta bantuan AI untuk memberikan saya perbaikan kode.
- Bagian yang dibantu: Rancangan model JSON,  autentikasi pada form, penanganan error, dan contoh test.
- Batasan dan verifikasi: AI tidak menjalankan aplikasi pada emulator saya atau memverifikasi deployment. Saya memeriksa perubahan dari sisi format, analyzer, test, serta uji manual yang disarankan sebelum menyatakan fitur berfungsi.