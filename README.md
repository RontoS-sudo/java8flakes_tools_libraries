# Reproducible Java & Python Development Environment (Nix Flakes)

Proyek ini menyediakan lingkungan pengembangan yang sepenuhnya reproduksibel menggunakan **Nix Flakes**. Semua tools, compiler, dan dependensi diisolasi sehingga tim dapat bekerja dengan versi yang konsisten—khususnya untuk ekosistem **Java 8 (OpenJDK 8)**, **Maven**, dan **Python (Poetry)**.

---

## Fitur

- Lingkungan reproducible berbasis Nix Flakes
- OpenJDK 8 dan tooling Java (Maven)
- Python dengan Poetry untuk manajemen paket
- SQLite sebagai database lokal ringan untuk pengujian
- Git tersedia di dalam environment

---

## Tools yang Tersedia

| Tool | Versi / Channel (contoh) | Kegunaan |
| :--- | :--- | :--- |
| OpenJDK 8 | `jdk8` (NixOS channel) | Java Development Kit (runtime & compiler)
| Apache Maven | `maven` | Build automation & manajemen dependensi untuk Java
| Poetry | `poetry` | Manajemen paket & virtual environments untuk Python
| Git | `git` | Version control
| SQLite | `sqlite` | Database lokal ringan

> Catatan: Versi aktual ditentukan di dalam `flake.nix` pada repository. Periksa file tersebut untuk rincian versi dan output yang tersedia.

---

## Prasyarat

1. Nix terinstal di mesin Anda dan fitur Flakes diaktifkan.
   - Rekomendasi: instalasi multi-user (daemon):

```bash
sh <(curl -L https://nixos.org/nix/install) --daemon
```

2. Aktifkan fitur Flakes dengan menambahkan di `~/.config/nix/nix.conf` atau `/etc/nix/nix.conf`:

```
experimental-features = nix-command flakes
```

3. Git (untuk clone repository).

---

## Cara Memulai (Quick Start)

1. Clone repository:

```bash
git clone https://github.com/RontoS-sudo/java8flakes_tools_libraries.git
cd java8flakes_tools_libraries
```

2. Masuk ke development shell yang disediakan oleh Flake:

- Jika flake menyediakan output `devShell` atau `defaultPackage`, jalankan (dari root repository):

```bash
nix develop
# atau bila perlu tentukan output: nix develop .#devShell
```

Setelah masuk, tool seperti `java`, `javac`, `mvn`, `poetry`, `git`, dan `sqlite3` akan tersedia di PATH.

---

## Contoh Penggunaan

Java (Maven):

```bash
# compile
mvn clean compile

# test
mvn test

# build (package)
mvn package
```

Python (Poetry):

```bash
# install dependencies yang didefinisikan di pyproject.toml
poetry install

# menjalankan script/console
poetry run python your_script.py
```

SQLite (lokal):

```bash
sqlite3 mydb.sqlite
```

---

## Struktur Repository

- `flake.nix` — konfigurasi Nix Flakes (tentukan paket dan devShell di sini)
- `default.nix` / file Nix lain — konfigurasi tambahan (jika ada)
- Folder Java & Python — contoh proyek / library (jika disertakan)

Periksa `flake.nix` untuk melihat output apa yang tersedia (`devShell`, `packages`, dsb.).

---

## Kontribusi

Silakan buka issue atau buat pull request jika Anda ingin menambahkan tool, memperbarui versi, atau memperbaiki dokumentasi. Sertakan keterangan perubahan dan alasan supaya mudah ditinjau.

---

## Lisensi

Tentukan lisensi proyek di file `LICENSE` (jika belum ada, tambahkan satu). Jika Anda ingin menggunakan lisensi umum, misalnya MIT, tambahkan file `LICENSE` dengan isi lisensi.

---

## Kontak

Jika ada pertanyaan, buka issue di repository atau hubungi pemilik repository.
