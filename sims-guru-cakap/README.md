# SIMS Guru Cakap - Sistem Informasi Manajemen Sekolah

## 🎯 Visi
Membangun aplikasi SIMS yang "hidup", adaptif terhadap Kurikulum Merdeka, dan mampu memfasilitasi pendekatan Deep Learning (Mindful-Meaningful-Joyful) di sekolah dasar Indonesia.

## 🏗️ Arsitektur Sistem

### 7 Pilar Administrasi Utama
1. **Administrasi Kurikulum**
   - Perencanaan pembelajaran (CP, ATP, Modul Ajar Deep Learning)
   - Kalender akademik, jadwal pelajaran, pembagian tugas guru
   - Program Semester, Program Tahunan, KKTP
   - Integrasi AI Qwen Studio untuk generate materi dari PDF Buku Ajar
   - Bank Materi PowerPoint berbasis AI

2. **Administrasi Kesiswaan**
   - PPDB (Penerimaan Siswa Baru)
   - Buku induk siswa, absensi, rapor
   - Data prestasi siswa

3. **Administrasi Kepegawaian**
   - Data guru/staf (PTK)
   - Kenaikan pangkat, mutasi
   - Sasaran Kinerja Pegawai (SKP)

4. **Administrasi Keuangan**
   - Pengelolaan dana BOS, SPP
   - Penyusunan RKT/RKAS
   - Laporan pertanggungjawaban keuangan

5. **Administrasi Sarana & Prasarana**
   - Inventarisasi gedung, alat peraga, buku perpustakaan
   - Perawatan fasilitas

6. **Administrasi Persuratan & Kearsipan**
   - Tata usaha sekolah
   - Surat masuk/keluar
   - Pengarsipan dokumen penting

7. **Administrasi Humas**
   - Kemitraan sekolah dengan orang tua/masyarakat

---

## 🚀 5 Dimensi Tambahan Strategis

### 1. 🧠 Modul Pedagogis Cerdas (Integrasi AI & Deep Learning)
- **AI Lesson Copilot**: Integrasi Qwen Studio untuk membaca PDF Buku Ajar/CP → generate Modul Ajar, ATP, PPT
- **Bank Diferensiasi**: Database aktivitas pembelajaran berdasarkan profil belajar siswa (Visual, Auditori, Kinestetik)
- **Asesmen Formatif Adaptif**: Kuis interaktif dengan tingkat kesulitan adaptif
- **Refleksi Deep Learning**: Jurnal guru untuk aspek Mindful, Meaningful, Joyful

### 2. 🛡️ Tata Kelola Data & Keamanan
- Anonimisasi data (compliance UU PDP No. 27/2022)
- Audit Trail (log aktivitas akses data)
- Manajemen Role Granular (Guru Kelas, Guru Mapel, Operator, Kepala Sekolah)
- Backup & Disaster Recovery (one-click backup ke cloud terenkripsi)

### 3. 🔗 Interoperabilitas & Ekosistem
- Sinkronisasi Dapodik (export/import format standar)
- Integrasi Rapor Pendidikan (dashboard visualisasi Asesmen Nasional)
- API Publik Terkontrol untuk modul pihak ketiga

### 4. 📱 Aksesibilitas & Inklusivitas
- Offline-First Architecture (input data tanpa internet, sync otomatis)
- Mobile Responsive & PWA (Progressive Web App)
- Dukungan Bahasa Daerah (opsional)
- Aksesibilitas Disabilitas (screen reader, kontras tinggi)

### 5. 🔄 Siklus Perbaikan Berkelanjutan
- Dashboard Analitik Sekolah (real-time visualization)
- Sistem Tiket & Bantuan (bug report, feature request)
- Modul Pelatihan Terintegrasi (video tutorial, walkthrough)
- Versioning Konten Ajar (tracking perubahan Modul Ajar/ATP)

---

## 🛠️ Stack Teknologi

### Frontend
- React.js / Next.js dengan TypeScript
- Tailwind CSS untuk styling
- PWA support untuk mobile
- Chart.js / Recharts untuk dashboard analitik

### Backend
- Node.js dengan Express.js / FastAPI (Python)
- PostgreSQL untuk database utama
- Redis untuk caching
- JWT untuk autentikasi

### AI Integration
- Qwen Studio API untuk pemrosesan PDF dan generate konten
- Vector Database (Pinecone/Chroma) untuk RAG (Retrieval Augmented Generation)

### Infrastructure
- Docker untuk containerization
- Nginx sebagai reverse proxy
- Cloud storage untuk backup (AWS S3 / Google Cloud Storage)

---

## 📂 Struktur Folder
```
sims-guru-cakap/
├── frontend/          # Aplikasi React/Next.js
├── backend/           # API Server (Node.js/FastAPI)
├── database/          # Schema, migrations, seeds
├── docs/              # Dokumentasi API, user manual
└── uploads/           # Penyimpanan file (PDF, gambar, dll)
```

---

## 👥 Role & Hak Akses
| Role | Hak Akses |
|------|-----------|
| Administrator | Full access semua modul |
| Kepala Sekolah | Dashboard analitik, laporan, approval |
| Guru Kelas | Kelas sendiri, modul ajar, nilai siswa |
| Guru Mapel | Mata pelajaran sendiri, nilai |
| Operator | Data master (siswa, guru, sarana) |
| Orang Tua | Rapor, absensi, komunikasi |

---

## 🎯 Kompetensi Guru yang Diinternalisasi
1. **Kompetensi Pedagogik**: Fitur pendukung perencanaan, asesmen, diferensiasi
2. **Kompetensi Kepribadian**: Etika, integritas, refleksi diri
3. **Kompetensi Sosial**: Kolaborasi, komunikasi dengan orang tua
4. **Kompetensi Profesional**: Pengembangan berkelanjutan, literasi digital

---

## 📝 Roadmap Pengembangan

### Phase 1: Core System (Minggu 1-4)
- Setup project structure
- Authentication & Authorization
- Database schema design
- CRUD untuk data master (siswa, guru, kelas)

### Phase 2: Modul Kurikulum (Minggu 5-8)
- Modul CP, ATP, Modul Ajar
- Integrasi Qwen Studio untuk AI Lesson Copilot
- Bank soal dan asesmen

### Phase 3: Kesiswaan & Nilai (Minggu 9-12)
- Absensi digital
- Input nilai dan rapor
- Dashboard prestasi siswa

### Phase 4: Keuangan & Sarpras (Minggu 13-16)
- Manajemen BOS/RKAS
- Inventaris sarana prasarana

### Phase 5: Advanced Features (Minggu 17-20)
- Offline-first architecture
- PWA mobile app
- Dashboard analitik
- Integrasi Dapodik

### Phase 6: Testing & Deployment (Minggu 21-24)
- User acceptance testing
- Security audit
- Deployment production
- Training pengguna

---

## 🤝 Kontribusi
Aplikasi ini dibangun untuk mendukung transformasi pendidikan dasar di Indonesia. Mari berkontribusi untuk mewujudkan Profil Guru Indonesia Cakap!
