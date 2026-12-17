# Menyiapkan repository publik Floe Releases

Repository publik ini hanya untuk distribusi aplikasi. Jangan upload source code private Floe ke sini.

## 1. Buat repository

1. Buka GitHub dan pilih **New repository**.
2. Nama yang disarankan: `Floe-Releases`.
3. Pilih **Public**.
4. Tambahkan deskripsi: `Official public releases of Floe for Windows.`
5. Tambahkan README atau buat repository kosong. Jika sudah ada README otomatis, sesuaikan dengan README dari paket ini.

## 2. Upload berkas dokumentasi

Upload isi folder ini ke root repository:

- `README.md`
- `LICENSE.txt`
- `CHANGELOG.md`
- `RELEASE-NOTES-TEMPLATE.md`
- `VERSION`
- `floe.ico`
- folder `tools/`

`REPOSITORY-SETUP.md` boleh disimpan untuk panduan internal atau dihapus setelah repository siap.

## 3. Buat GitHub Release

1. Buka tab **Releases** lalu pilih **Draft a new release**.
2. Buat tag sesuai versi build, misalnya `v0.7` hanya jika file installer memang build versi 0.7.
3. Isi judul release, misalnya `Floe 0.7`.
4. Salin dan lengkapi template dari `RELEASE-NOTES-TEMPLATE.md`.
5. Lampirkan file installer `.exe` pada bagian aset release. Jangan hanya menulis URL di README.
6. Publikasikan release.

## 4. Pastikan file dapat diakses publik

Buka repository dan halaman Releases dari browser Incognito/Private tanpa login GitHub. Pastikan release dan file installer dapat diunduh.

## 5. Format link download untuk website

Setelah tahu username GitHub, nama repository, dan nama file installer yang persis, gunakan format berikut:

`https://github.com/USERNAME/Floe-Releases/releases/latest/download/NAMA-FILE-INSTALLER.exe`

Ganti `USERNAME` dan `NAMA-FILE-INSTALLER.exe` dengan nilai yang benar-benar digunakan. Nama file pada URL harus sama persis dengan nama asset yang dilampirkan ke release.

## 6. Sebelum menerbitkan

- Pastikan installer berasal dari build Floe milikmu.
- Jangan upload file konfigurasi lokal, API key, token, sertifikat pribadi, atau data pengguna.
- Jangan menaruh source code private di repository publik.
- Buat checksum SHA-256 dan cantumkan di release notes.
- Uji link unduhan tanpa login GitHub.
