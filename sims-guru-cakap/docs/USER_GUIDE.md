# 🎯 User Guide SIMS Guru Cakap

## Panduan Lengkap untuk Pengguna

---

## 👥 Berdasarkan Peran Pengguna

### 1. Administrator Sekolah

**Tugas Utama:**
- Mengelola semua aspek sistem
- Membuat dan mengelola akun pengguna
- Monitoring aktivitas sistem
- Backup dan restore data

**Fitur yang Diakses:**
- ✅ Semua modul tersedia
- ✅ Manajemen user (CRUD)
- ✅ Audit trail & log aktivitas
- ✅ Konfigurasi sistem
- ✅ Backup database

**Tips Penggunaan:**
1. Selalu backup data sebelum melakukan perubahan besar
2. Review audit trail secara berkala
3. Berikan hak akses sesuai kebutuhan (principle of least privilege)

---

### 2. Kepala Sekolah

**Tugas Utama:**
- Monitoring kinerja sekolah
- Approval dokumen penting
- Analisis dashboard
- Evaluasi guru dan staf

**Fitur yang Diakses:**
- 📊 Dashboard Analitik Sekolah
- 📈 Laporan Kinerja Guru
- 💰 Laporan Keuangan (BOS/RKAS)
- 📝 Approval Modul Ajar
- 👥 Data Siswa & Guru
- 📋 Hasil Asesmen Nasional

**Workflow Harian:**
```
1. Login → Dashboard
2. Cek notifikasi approval yang pending
3. Review laporan harian/mingguan
4. Approve/reject modul ajar baru
5. Monitor kehadiran guru & siswa
```

---

### 3. Guru Kelas

**Tugas Utama:**
- Mengelola kelas sendiri
- Membuat modul ajar Deep Learning
- Input absensi & nilai siswa
- Refleksi pembelajaran

**Fitur yang Diakses:**
- 📚 Modul Ajar (AI Lesson Copilot)
- 📅 Jadwal Pelajaran
- ✅ Absensi Siswa
- 📊 Input Nilai & Rapor
- 🎯 Refleksi Deep Learning
- 💬 Komunikasi dengan Orang Tua

**Cara Membuat Modul Ajar dengan AI:**

**Langkah 1: Upload Referensi**
- Buka menu "Modul Ajar"
- Klik "Buat dengan AI"
- Upload PDF Buku Ajar atau CP
- Pilih mata pelajaran, kelas, fase

**Langkah 2: Configure AI**
```
- Subject: Matematika
- Class: 4A
- Phase: B
- Topic: Pecahan Sederhana
- Duration: 2 x 35 menit
```

**Langkah 3: Generate & Edit**
- AI akan generate draft modul ajar
- Review komponen Deep Learning:
  - 🧘 Mindful: Apakah siswa sadar tujuan belajar?
  - 💡 Meaningful: Apakah materi relevan dengan kehidupan?
  - 😊 Joyful: Apakah aktivitas menyenangkan?
- Edit sesuai kebutuhan kelas Anda

**Langkah 4: Submit untuk Approval**
- Simpan sebagai draft atau submit ke Kepala Sekolah
- Status berubah: Draft → Review → Approved → Published

**Tips Efektif:**
1. Gunakan AI Lesson Copilot untuk hemat waktu (hingga 70%)
2. Personalisasi hasil AI dengan konteks kelas Anda
3. Dokumentasikan refleksi setelah mengajar
4. Share modul terbaik dengan rekan guru di KKG

---

### 4. Guru Mata Pelajaran

**Tugas Utama:**
- Mengajar sesuai mata pelajaran
- Membuat modul ajar spesifik
- Menilai kompetensi siswa

**Fitur yang Diakses:**
- 📖 Modul Ajar Mapel
- 📝 Bank Soal
- 📊 Nilai Siswa per Mapel
- 📅 Jadwal Mengajar

**Perbedaan dengan Guru Kelas:**
- Hanya melihat siswa di mapel yang diampu
- Fokus pada kompetensi spesifik mapel
- Kolaborasi dengan guru kelas untuk penilaian holistik

---

### 5. Operator Sekolah

**Tugas Utama:**
- Input data master (siswa, guru, kelas)
- Sinkronisasi Dapodik
- Pengelolaan surat menyurat
- Inventaris sarana prasarana

**Fitur yang Diakses:**
- 👨‍🎓 Data Siswa (PPDB, Buku Induk)
- 👩‍🏫 Data Guru/PTK
- 🏫 Data Sarana Prasarana
- ✉️ Persuratan
- 🔄 Export/Import Dapodik

**Workflow PPDB:**
```
1. Buka menu PPDB
2. Verifikasi berkas pendaftar
3. Update status: Submitted → Verified → Accepted/Rejected
4. Generate nomor pendaftaran
5. Umumkan hasil seleksi
6. Lakukan daftar ulang
```

**Tips:**
1. Backup data sebelum sinkronisasi Dapodik
2. Validasi data sebelum submit
3. Gunakan fitur bulk upload untuk input massal

---

### 6. Orang Tua/Wali Siswa

**Tugas Utama:**
- Memantau perkembangan anak
- Komunikasi dengan guru
- Pembayaran SPP (jika ada)

**Fitur yang Diakses:**
- 📊 Rapor & Nilai Anak
- ✅ Riwayat Absensi
- 💬 Pesan dari Guru
- 💰 Tagihan SPP
- 🏆 Prestasi Anak

**Cara Akses:**
1. Dapatkan akun dari operator sekolah
2. Login dengan NISN anak sebagai username
3. Pilih anak jika memiliki lebih dari 1 anak di sekolah

---

## 📱 Fitur Unggulan

### AI Lesson Copilot 🤖

**Apa itu?**
Asisten AI berbasis Qwen Studio yang membantu guru membuat perangkat pembelajaran otomatis.

**Kemampuan:**
- 📄 Membaca & memahami PDF Buku Ajar
- 🎯 Extract Capaian Pembelajaran (CP)
- 📝 Generate Modul Ajar lengkap
- 🎨 Buat slide PowerPoint otomatis
- 📊 Generate soal asesmen

**Prompt Template untuk AI:**
```
"Buatkan modul ajar Deep Learning untuk:
- Mata Pelajaran: {mapel}
- Kelas/Fase: {kelas}/{fase}
- Topik: {topik}
- Alokasi Waktu: {durasi}

Komponen Deep Learning:
- Mindful: {tujuan kesadaran}
- Meaningful: {konteks kehidupan nyata}
- Joyful: {aktivitas menyenangkan}

Diferensiasi: Visual, Auditori, Kinestetik
Asesmen: Formatif & Sumatif"
```

---

### Refleksi Deep Learning 🧘

**Mengapa Penting?**
Memastikan pembelajaran tidak hanya transfer pengetahuan, tetapi juga:
- **Mindful**: Siswa sadar tujuan & proses belajar
- **Meaningful**: Materi bermakna untuk kehidupan
- **Joyful**: Pengalaman belajar menyenangkan

**Cara Mengisi Refleksi:**

Setiap selesai pembelajaran, isi jurnal refleksi:

```markdown
## Refleksi Pembelajaran
Tanggal: [DD/MM/YYYY]
Modul: [Nama Modul]

### Mindful Aspect
- Apakah siswa memahami tujuan pembelajaran?
- Bagaimana tingkat kesadaran siswa selama belajar?
- Strategi apa yang digunakan untuk meningkatkan mindfulness?

### Meaningful Aspect
- Koneksi apa yang dibuat siswa dengan kehidupan nyata?
- Contoh konkret pemahaman bermakna yang terlihat
- Relevansi materi dengan konteks lokal

### Joyful Aspect
- Aktivitas mana yang paling disukai siswa?
- Ekspresi kegembiraan yang teramati
- Ide untuk meningkatkan engagement下次

### Student Engagement Rating: ⭐⭐⭐⭐☆ (4/5)

### Challenges
[Kendala yang dihadapi]

### Improvements for Next Time
[Rencana perbaikan]
```

---

### Dashboard Analitik 📊

**Untuk Kepala Sekolah:**

Real-time visualization:
- 📈 Tren Kehadiran Siswa & Guru
- 🎯 Capaian Kompetensi per Kelas
- 💰 Realisasi Anggaran BOS
- 📚 Progress Penyusunan Modul Ajar
- 🏆 Prestasi Siswa

**Alert System:**
- ⚠️ Notifikasi absensi rendah (<75%)
- ⚠️ Nilai rata-rata di bawah KKTP
- ⚠️ Anggaran mendekati limit
- ⚠️ Modul ajar belum disubmit

---

## 🔒 Keamanan & Privasi

### Best Practices

**Untuk Semua Pengguna:**
1. Jangan share password dengan siapapun
2. Logout setelah selesai menggunakan
3. Ganti password secara berkala (3 bulan)
4. Gunakan password kuat (min 8 karakter, kombinasi huruf-angka-simbol)

**Untuk Administrator:**
1. Enable two-factor authentication (coming soon)
2. Review audit trail mingguan
3. Backup data harian
4. Update sistem secara berkala

### Perlindungan Data Siswa

Sesuai UU PDP No. 27/2022:
- ✅ Data anonim untuk testing/development
- ✅ Akses terbatas berdasarkan role
- ✅ Enkripsi data sensitif
- ✅ Audit trail semua akses data
- ✅ Right to be forgotten (hapus data atas permintaan)

---

## 📞 Troubleshooting Umum

### Masalah Login
**Gejala:** Tidak bisa login
**Solusi:**
1. Pastikan username/password benar (case-sensitive)
2. Cek koneksi internet
3. Clear browser cache
4. Hubungi administrator jika akun terkunci

### Data Tidak Tersimpan
**Gejala:** Form tidak tersimpan setelah submit
**Solusi:**
1. Cek koneksi internet
2. Pastikan semua field wajib terisi
3. Cek ukuran file upload (max 10MB)
4. Coba lagi atau hubungi operator

### AI Tidak Generate Modul
**Gejala:** Error saat generate dengan AI
**Solusi:**
1. Pastikan PDF terbaca dengan baik
2. Cek kuota API Qwen Studio
3. Gunakan prompt yang lebih spesifik
4. Coba upload ulang dokumen

---

## 🎓 Pelatihan & Pengembangan

### Modul Pelatihan Terintegrasi

Dalam aplikasi tersedia:
- 📹 Video tutorial setiap fitur
- 📝 Walkthrough interaktif
- ❓ FAQ & Knowledge Base
- 💬 Forum diskusi guru

### Sertifikasi Guru Cakap

Gunakan SIMS ini untuk portofolio:
1. Dokumentasi modul ajar inovatif
2. Refleksi Deep Learning konsisten
3. Kolaborasi dengan rekan guru
4. Peningkatan kompetensi digital

---

## 📝 Glossary

| Istilah | Pengertian |
|---------|------------|
| **SIMS** | Sistem Informasi Manajemen Sekolah |
| **CP** | Capaian Pembelajaran (Kurikulum Merdeka) |
| **ATP** | Alur Tujuan Pembelajaran |
| **KKTP** | Kriteria Ketercapaian Tujuan Pembelajaran |
| **Deep Learning** | Pendekatan pembelajaran Mindful-Meaningful-Joyful |
| **AI Lesson Copilot** | Asisten AI untuk membuat modul ajar |
| **Dapodik** | Data Pokok Pendidikan |
| **BOS** | Bantuan Operasional Sekolah |
| **RKAS** | Rencana Kegiatan dan Anggaran Sekolah |
| **PTK** | Pendidik dan Tenaga Kependidikan |

---

## 🌟 Tips Menjadi Guru Cakap

1. **Manfaatkan AI dengan Bijak**
   - AI adalah asisten, bukan pengganti kreativitas guru
   - Personalisasi hasil AI untuk konteks kelas Anda
   - Terus kembangkan kompetensi pedagogik

2. **Reflektif & Inovatif**
   - Rutin mengisi refleksi Deep Learning
   - Eksperimen dengan strategi pembelajaran baru
   - Share best practice dengan rekan guru

3. **Kolaboratif**
   - Gunakan fitur sharing modul antar guru
   - Participate dalam KKG online
   - Feedback konstruktif untuk modul rekan

4. **Data-Driven Decision**
   - Manfaatkan dashboard untuk analisis
   - Intervensi dini berdasarkan data
   - Track progress siswa secara holistik

5. **Continuous Learning**
   - Ikuti modul pelatihan dalam aplikasi
   - Update kompetensi digital
   - Adaptif terhadap teknologi baru

---

**Selamat menggunakan SIMS Guru Cakap!**  
*Bersama mewujudkan Profil Guru Indonesia Cakap!* 🎓✨
