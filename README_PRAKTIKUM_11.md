# Praktikum 11 — Pengujian Perangkat Lunak (Flask)

Paket ini berisi berkas pengujian dan dokumentasi pendamping untuk repository resmi dosen:
https://github.com/Chandu3024/student-management-system-flask

**Penting:** paket ini bukan salinan aplikasi Flask. Modul praktikum secara khusus meminta mahasiswa menguji repository tersebut. Karena itu, ekstrak ZIP ini lalu salin folder `tests`, `pytest.ini`, `requirements-testing.txt`, `RUN_PRAKTIKUM_11.bat`, dan dokumen ini ke folder hasil clone repository resmi.

## 1. Persiapan project

Jalankan perintah berikut di terminal:

```powershell
git clone https://github.com/Chandu3024/student-management-system-flask.git
cd student-management-system-flask
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python init_db.py
python app.py
```

Pastikan aplikasi bisa dibuka di `http://127.0.0.1:5000`, lalu hentikan server dengan Ctrl+C sebelum menjalankan pengujian.

Repository yang dirujuk menyediakan Flask, SQLite, login admin, dashboard, tambah/edit/hapus/cari mahasiswa, serta kerangka Selenium dan Pytest. Struktur file dan perintah dapat mengikuti versi repository yang diunduh.

## 2. Pasang paket pengujian

Salin berkas pendamping ke root folder repository, kemudian jalankan:

```powershell
pip install -r requirements-testing.txt
```

## 3. Jalankan Unit dan Integration Testing

```powershell
python -m pytest tests -v
```

Unit test memeriksa struktur data model dan pola validasi yang digunakan aplikasi. Integration test menggunakan Flask test client dan database aplikasi untuk memeriksa login, pembatasan akses dashboard, penambahan mahasiswa, validasi input, serta endpoint JSON.

Fixture membuat data akun uji `admin_test` dengan password `PasswordTest123!`. Akun ini hanya untuk pengujian lokal. Jangan gunakan password tersebut pada aplikasi produksi.

## 4. Test Coverage

```powershell
python -m pytest tests --cov=app --cov=models --cov-report=term-missing --cov-report=html:tests_reports/coverage_html
```

Baca nilai `Stmts`, `Miss`, `Cover`, dan `Missing`. Coverage bukan jaminan bebas bug. Catat nilai yang benar-benar muncul di terminal; jangan mengisi angka perkiraan ke laporan.

## 5. System Testing manual

Jalankan aplikasi dengan `python app.py`, buka browser, lalu uji skenario berikut menggunakan data fiktif:

| ID | Skenario | Hasil yang diharapkan | Hasil aktual |
|---|---|---|---|
| ST01 | Login dengan akun valid | Masuk ke dashboard | Isi setelah uji |
| ST02 | Login dengan password salah | Login ditolak dan pesan muncul | Isi setelah uji |
| ST03 | Membuka dashboard tanpa login | Dialihkan ke halaman login | Isi setelah uji |
| ST04 | Menambah mahasiswa valid | Data tersimpan dan tampil | Isi setelah uji |
| ST05 | Mencari mahasiswa | Hasil sesuai kata kunci | Isi setelah uji |
| ST06 | Mengedit mahasiswa | Perubahan tersimpan | Isi setelah uji |
| ST07 | Menghapus mahasiswa | Data terhapus dari daftar | Isi setelah uji |
| ST08 | Membuka detail mahasiswa | Detail yang dipilih tampil | Isi setelah uji |

Ambil screenshot untuk setiap bukti penting. Kolom hasil aktual dan status Pass/Fail harus diisi setelah pengujian benar-benar dilakukan.

## 6. Integration test tambahan untuk dikerjakan saat eksplorasi

Jika fitur tersedia pada versi repository lokal, uji:
- Form tambah → route Flask → model → SQLite.
- Database → dashboard/daftar mahasiswa.
- Form edit → model → database.
- Route hapus → database.
- Form pencarian → query database → tampilan.

Jangan mengklaim skenario lulus jika belum dijalankan. Catat error, screenshot, dan langkah reproduksi bila ditemukan.

## 7. Laporan hasil

Gunakan format tabel berikut dalam laporan kelompok:

| ID | Skenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| UT01 | Pemeriksaan model Student | Objek menyimpan field sesuai model | Isi setelah uji | Pass/Fail |
| IT01 | Login dan akses dashboard | Dashboard dapat dibuka setelah login | Isi setelah uji | Pass/Fail |
| IT02 | Tambah mahasiswa | Record masuk ke database | Isi setelah uji | Pass/Fail |
| ST01 | Alur login melalui browser | Pengguna masuk ke dashboard | Isi setelah uji | Pass/Fail |

Sistematika laporan mengikuti modul: identitas dan pembagian tugas, tujuan/deskripsi aplikasi, lingkungan pengujian, instalasi dan bukti aplikasi berjalan, hasil Unit Testing, Coverage, Integration Testing, System Testing, bug dan pengujian ulang, serta kesimpulan.

## Catatan penting tentang batas pengerjaan

- Test suite disusun berdasarkan struktur dan perilaku yang terlihat pada repository GitHub.
- Kode sumber aplikasi tidak diubah oleh paket ini.
- Pengujian belum dijalankan terhadap salinan lokal repository karena folder aplikasi harus di-clone pada komputer mahasiswa terlebih dahulu.
- Hasil aktual, coverage, screenshot, dan status akhir harus berasal dari eksekusi pada perangkat kelompok.
