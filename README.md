# Reproducible Python & Java Development Environment

Proyek ini menyediakan lingkungan pengembangan (*development environment*) yang sepenuhnya reproduksibel menggunakan **Nix Flakes**. Semua tools, compiler, dan dependensi akan diisolasi di dalam shell ini tanpa mengotori sistem global komputer Anda.
konfigurasi Flake ini juga telah dikonfigurasi sepenuhnya untuk mendukung ekosistem **Java (JDK 8)**, **Maven**, **Poetry**, serta database lokal **SQLite**.

---

## Tools yang Tersedia

Ketika masuk ke dalam environment Nix ini, tools berikut otomatis terinstal dan langsung siap digunakan:

| Tool | Versi / Channel | Kegunaan |
| :--- | :--- | :--- |
| **OpenJDK 8** | `jdk8` (Nixos-24.05) | Java Development Kit runtime & compiler |
| **Apache Maven** | `maven` | Build automation & manajemen dependensi Java |
| **Poetry** | `poetry` | Package & dependency management untuk Python |
| **Git** | `git` | Version control system |
| **SQLite** | `sqlite` | Database SQL lokal yang ringan |

---

## 🚀 Cara Memulai

### 1. Prasyarat: Install Nix
Pastikan Anda sudah menginstal **Nix** di komputer Anda dan mengaktifkan fitur **Flakes**.

* **Rekomendasi Instalasi (Multi-user):**
  ```bash
  sh <(curl -L [https://nixos.org/nix/install](https://nixos.org/nix/install)) --daemon

  Mengaktifkan Flakes:
Tambahkan baris berikut ke dalam file konfigurasi Nix Anda (biasanya di ~/.config/nix/nix.conf atau /etc/nix/nix.conf):
experimental-features = nix-command flakes

