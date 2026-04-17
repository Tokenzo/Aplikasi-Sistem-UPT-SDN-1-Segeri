# 🚀 Panduan Instalasi SIMS Guru Cakap

## Prasyarat Sistem

Sebelum memulai, pastikan sistem Anda telah terinstall:

- **Node.js** versi 18.x atau lebih baru
- **PostgreSQL** versi 14.x atau lebih baru
- **npm** atau **yarn** package manager
- **Git** untuk version control

---

## 📋 Langkah Instalasi

### 1. Clone Repository

```bash
cd /workspace
git clone <repository-url> sims-guru-cakap
cd sims-guru-cakap
```

### 2. Setup Database PostgreSQL

```bash
# Login ke PostgreSQL
sudo -u postgres psql

# Buat database baru
CREATE DATABASE sims_guru_cakap;

# Buat user (opsional)
CREATE USER sims_user WITH PASSWORD 'your_password';
GRANT ALL PRIVILEGES ON DATABASE sims_guru_cakap TO sims_user;

# Keluar dari PostgreSQL
\q

# Import schema database
psql -U postgres -d sims_guru_cakap -f database/schema.sql
```

### 3. Konfigurasi Backend

```bash
cd backend

# Copy file environment
cp .env.example .env

# Edit file .env dengan text editor
nano .env
```

**Isi file `.env` dengan konfigurasi Anda:**

```env
# Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=sims_guru_cakap
DB_USER=postgres
DB_PASSWORD=your_secure_password_here

# JWT Authentication
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
JWT_EXPIRE=7d

# Server Configuration
PORT=3000
NODE_ENV=development

# File Upload
UPLOAD_PATH=./uploads
MAX_FILE_SIZE=10485760

# Qwen Studio AI API (optional)
QWEN_API_KEY=your_qwen_api_key_here
QWEN_API_URL=https://api.qwen.ai/v1

# Security
BCRYPT_ROUNDS=10

# Logging
LOG_LEVEL=info

# CORS Origins
CORS_ORIGINS=http://localhost:3000,http://localhost:5173
```

### 4. Install Dependencies

```bash
# Di folder backend
npm install

# Atau dengan yarn
yarn install
```

### 5. Jalankan Server Development

```bash
# Di folder backend
npm run dev
```

Server akan berjalan di: **http://localhost:3000**

---

## 🧪 Testing API

### Test Health Check

```bash
curl http://localhost:3000/api/health
```

**Expected Response:**
```json
{
  "success": true,
  "message": "SIMS Guru Cakap API is running!",
  "timestamp": "2024-01-15T08:00:00.000Z",
  "version": "1.0.0"
}
```

### Test Register User

```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "email": "admin@sims.sch.id",
    "password": "admin123",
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
    "password": "admin123"
  }'
```

---

## 🛠️ Production Deployment

### 1. Build untuk Production

```bash
# Set environment ke production
export NODE_ENV=production

# Install dependencies production saja
npm install --production
```

### 2. Setup Process Manager (PM2)

```bash
# Install PM2 globally
npm install -g pm2

# Start aplikasi dengan PM2
pm2 start src/index.js --name sims-guru-cakap

# Auto-start on reboot
pm2 startup
pm2 save
```

### 3. Setup Nginx Reverse Proxy (Optional)

```nginx
server {
    listen 80;
    server_name sims-gurucakap.sch.id;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

### 4. Setup SSL dengan Let's Encrypt

```bash
sudo certbot --nginx -d sims-gurucakap.sch.id
```

---

## 📁 Struktur Folder

```
sims-guru-cakap/
├── backend/
│   ├── src/
│   │   ├── config/         # Database & configuration
│   │   ├── controllers/    # Business logic
│   │   ├── middleware/     # Auth, validation, etc.
│   │   ├── routes/         # API routes
│   │   ├── services/       # External services (AI, email)
│   │   ├── utils/          # Helper functions
│   │   └── index.js        # Entry point
│   ├── database/
│   │   ├── schema.sql      # Database schema
│   │   ├── migrate.js      # Migration scripts
│   │   └── seed.js         # Seed data
│   ├── uploads/            # Uploaded files
│   ├── .env                # Environment variables
│   ├── .env.example        # Environment template
│   └── package.json
├── frontend/               # React/Next.js app (coming soon)
├── docs/                   # Documentation
└── README.md
```

---

## 🔧 Troubleshooting

### Database Connection Error

```bash
# Cek PostgreSQL status
sudo systemctl status postgresql

# Restart PostgreSQL
sudo systemctl restart postgresql

# Cek koneksi
psql -U postgres -d sims_guru_cakap -c "SELECT 1"
```

### Port Already in Use

```bash
# Cari proses yang menggunakan port 3000
lsof -i :3000

# Kill proses
kill -9 <PID>

# Atau ubah port di .env
PORT=3001
```

### Permission Error pada Uploads

```bash
# Set permission yang benar
chmod -R 755 backend/uploads
chown -R www-data:www-data backend/uploads
```

---

## 📞 Bantuan & Support

Jika mengalami kendala saat instalasi:

1. Cek log error di terminal
2. Pastikan semua prasyarat terpenuhi
3. Verifikasi konfigurasi di file `.env`
4. Hubungi tim support: support@sims-gurucakap.sch.id

---

## ✅ Checklist Instalasi

- [ ] Node.js terinstall (cek: `node --version`)
- [ ] PostgreSQL terinstall (cek: `psql --version`)
- [ ] Database `sims_guru_cakap` dibuat
- [ ] Schema database diimport
- [ ] File `.env` dikonfigurasi
- [ ] Dependencies terinstall
- [ ] Server berjalan tanpa error
- [ ] API health check berhasil
- [ ] Bisa login dengan user admin

---

**Selamat! SIMS Guru Cakap siap digunakan! 🎉**
