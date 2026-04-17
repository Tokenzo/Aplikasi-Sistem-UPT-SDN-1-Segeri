# 📘 Dokumentasi API SIMS Guru Cakap

## Base URL
```
Development: http://localhost:3000/api
Production: https://api.sims-gurucakap.sch.id/api
```

---

## 🔐 Authentication

### Register User
**Endpoint:** `POST /auth/register`

**Request Body:**
```json
{
  "username": "guru.sd",
  "email": "guru@sd.sch.id",
  "password": "password123",
  "full_name": "Guru Kelas SD",
  "role": "guru_kelas"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User berhasil didaftarkan.",
  "data": {
    "id": 1,
    "username": "guru.sd",
    "email": "guru@sd.sch.id",
    "full_name": "Guru Kelas SD",
    "role": "guru_kelas",
    "created_at": "2024-01-15T08:00:00.000Z"
  }
}
```

---

### Login
**Endpoint:** `POST /auth/login`

**Request Body:**
```json
{
  "username": "guru.sd",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login berhasil.",
  "data": {
    "user": {
      "id": 1,
      "username": "guru.sd",
      "email": "guru@sd.sch.id",
      "full_name": "Guru Kelas SD",
      "role": "guru_kelas",
      "is_active": true,
      "last_login": "2024-01-15T08:30:00.000Z"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

---

### Get Profile
**Endpoint:** `GET /auth/profile`  
**Headers:** `Authorization: Bearer <token>`

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "username": "guru.sd",
    "email": "guru@sd.sch.id",
    "full_name": "Guru Kelas SD",
    "role": "guru_kelas",
    "is_active": true,
    "last_login": "2024-01-15T08:30:00.000Z",
    "nuptk": "1234567890",
    "nip": "198501012010011001",
    "teacher_type": "PNS",
    "education_level": "S1 Pendidikan Guru SD",
    "major": "Pendidikan Guru Sekolah Dasar"
  }
}
```

---

## 📚 Endpoints yang Tersedia

### Authentication (`/api/auth`)
| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/register` | Register user baru | ❌ |
| POST | `/login` | Login user | ❌ |
| GET | `/profile` | Get profil user | ✅ |
| PUT | `/profile` | Update profil user | ✅ |
| PUT | `/change-password` | Ganti password | ✅ |

### Students (`/api/students`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get all students |
| POST | `/` | Create new student |
| GET | `/:id` | Get student by ID |
| PUT | `/:id` | Update student |
| DELETE | `/:id` | Delete student |

### Teachers (`/api/teachers`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get all teachers |
| POST | `/` | Create new teacher |
| GET | `/:id` | Get teacher by ID |
| PUT | `/:id` | Update teacher |

### Classes (`/api/classes`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get all classes |
| POST | `/` | Create new class |
| GET | `/:id` | Get class by ID |

### Teaching Modules (`/api/modules`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get all teaching modules |
| POST | `/` | Create new module |
| POST | `/ai-generate` | Generate module with AI (Qwen) |
| GET | `/:id` | Get module by ID |
| PUT | `/:id` | Update module |

### Attendance (`/api/attendance`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get attendance records |
| POST | `/` | Record attendance |
| PUT | `/:id` | Update attendance |

### Assessments (`/api/assessments`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get assessments |
| POST | `/` | Create assessment |
| POST | `/:id/scores` | Input student scores |

### Finance (`/api/finance`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/budgets` | Get budget plans |
| POST | `/budgets` | Create budget plan |
| GET | `/transactions` | Get transactions |
| POST | `/transactions` | Create transaction |

### Facilities (`/api/facilities`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get facilities |
| POST | `/` | Add facility |
| PUT | `/:id` | Update facility |

### Letters (`/api/letters`) - *Coming Soon*
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Get letters |
| POST | `/` | Create letter |
| PUT | `/:id` | Update letter |

---

## 🔒 Role-Based Access Control

| Role | Can Access |
|------|-----------|
| `administrator` | All endpoints |
| `kepala_sekolah` | Dashboard, reports, approvals, all read access |
| `guru_kelas` | Own class data, modules, attendance, scores |
| `guru_mapel` | Own subject data, modules, scores |
| `operator` | Master data (students, teachers, classes) |
| `orang_tua` | Own child's data only (read-only) |

---

## 📝 Error Handling

All errors follow this format:

```json
{
  "success": false,
  "message": "Error description here"
}
```

### Common HTTP Status Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 500 | Internal Server Error |

---

## 🎯 Fitur AI Lesson Copilot (Qwen Integration)

### Generate Modul Ajar dengan AI
**Endpoint:** `POST /api/modules/ai-generate`  
**Headers:** `Authorization: Bearer <token>`  
**Content-Type:** `multipart/form-data`

**Request:**
- Upload PDF Buku Ajar atau dokumen CP
- Specify subject, class, phase
- Optional: specific learning objectives

**Response:**
```json
{
  "success": true,
  "message": "Modul ajar berhasil digenerate oleh AI.",
  "data": {
    "module_id": 123,
    "title": "Modul Ajar Matematika - Pecahan",
    "mindful_component": "...",
    "meaningful_component": "...",
    "joyful_component": "...",
    "learning_activities": [...],
    "assessment_plan": "...",
    "differentiation_strategy": "..."
  }
}
```

---

## 🚀 Quick Start

1. **Setup Database:**
   ```bash
   createdb sims_guru_cakap
   psql sims_guru_cakap < database/schema.sql
   ```

2. **Install Dependencies:**
   ```bash
   cd backend
   npm install
   ```

3. **Configure Environment:**
   ```bash
   cp .env.example .env
   # Edit .env dengan konfigurasi Anda
   ```

4. **Run Server:**
   ```bash
   npm run dev
   ```

5. **Test API:**
   ```bash
   curl http://localhost:3000/api/health
   ```

---

## 📞 Support

Untuk bantuan teknis atau pertanyaan, hubungi:
- Email: support@sims-gurucakap.sch.id
- Documentation: https://docs.sims-gurucakap.sch.id
