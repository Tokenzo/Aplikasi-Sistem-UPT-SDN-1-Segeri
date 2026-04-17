# SIMS Guru Cakap - Docker Quick Start

## 🚀 Menjalankan dengan Docker (Recommended)

### Prasyarat
- Docker Desktop terinstall
- Docker Compose terinstall

### Langkah Cepat

1. **Clone & Setup**
```bash
cd /workspace/sims-guru-cakap
cp backend/.env.example backend/.env
# Edit backend/.env sesuai kebutuhan
```

2. **Jalankan Semua Service**
```bash
docker-compose up -d
```

3. **Cek Status**
```bash
docker-compose ps
```

4. **Lihat Log**
```bash
docker-compose logs -f backend
```

5. **Akses API**
- Backend: http://localhost:3000
- Health Check: http://localhost:3000/api/health

6. **Stop Services**
```bash
docker-compose down
```

---

## 💻 Menjalankan Manual (Development)

### 1. Install PostgreSQL

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
sudo systemctl start postgresql
```

**Windows:** Download dari https://www.postgresql.org/download/windows/

**macOS:** 
```bash
brew install postgresql
brew services start postgresql
```

### 2. Setup Database

```bash
# Login ke PostgreSQL
sudo -u postgres psql

# Buat database
CREATE DATABASE sims_guru_cakap;

# Keluar
\q

# Import schema
psql -U postgres -d sims_guru_cakap -f database/schema.sql
```

### 3. Setup Backend

```bash
cd backend

# Copy environment file
cp .env.example .env

# Edit .env
nano .env

# Install dependencies
npm install

# Jalankan development server
npm run dev
```

Server berjalan di: http://localhost:3000

---

## 🧪 Testing

### Test Health Check
```bash
curl http://localhost:3000/api/health
```

### Test Register Admin
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "email": "admin@sims.sch.id",
    "password": "Admin123!",
    "full_name": "Administrator SIMS",
    "role": "administrator"
  }'
```

### Test Login
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "password": "Admin123!"
  }'
```

---

## 🔧 Troubleshooting Docker

### Container Tidak Start
```bash
# Cek log
docker-compose logs postgres
docker-compose logs backend

# Restart services
docker-compose restart
```

### Database Connection Error
```bash
# Pastikan postgres healthy
docker-compose ps

# Cek koneksi dari backend
docker-compose exec backend ping postgres
```

### Reset Database
```bash
# Stop dan hapus volumes
docker-compose down -v

# Start ulang (database akan dibuat dari awal)
docker-compose up -d
```

### Akses Database dari Host
```bash
# Connect ke container
docker-compose exec postgres psql -U postgres -d sims_guru_cakap

# Atau dari host (jika port 5432 exposed)
psql -h localhost -U postgres -d sims_guru_cakap
```

---

## 📊 Monitoring

### Resource Usage
```bash
docker stats
```

### Log Real-time
```bash
docker-compose logs -f
```

### Backup Database
```bash
# Export database
docker-compose exec postgres pg_dump -U postgres sims_guru_cakap > backup.sql

# Import database
docker-compose exec -T postgres psql -U postgres sims_guru_cakap < backup.sql
```

---

## 🎯 Next Steps

Setelah instalasi berhasil:

1. **Login sebagai Admin**
   - URL: http://localhost:3000
   - Username: admin
   - Password: (yang Anda set saat register)

2. **Buat User Pertama**
   - Buka menu User Management
   - Tambahkan Kepala Sekolah, Guru, Operator

3. **Input Data Master**
   - Data Siswa
   - Data Guru
   - Data Kelas

4. **Mulai Gunakan Fitur**
   - Buat Modul Ajar dengan AI
   - Input Absensi
   - Kelola Keuangan

---

## 📞 Support

Butuh bantuan?
- 📖 Baca dokumentasi lengkap di `/docs`
- 🐛 Report bug di GitHub Issues
- 💬 Diskusi di Forum Guru Cakap

**Selamat menggunakan SIMS Guru Cakap!** 🎓
