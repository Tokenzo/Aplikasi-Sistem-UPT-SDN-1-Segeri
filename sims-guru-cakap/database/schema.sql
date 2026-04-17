-- ============================================
-- SIMS GURU CAKAP - DATABASE SCHEMA
-- ============================================

-- 1. USERS & AUTHENTICATION
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL CHECK (role IN ('administrator', 'kepala_sekolah', 'guru_kelas', 'guru_mapel', 'operator', 'orang_tua')),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. DATA SISWA
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    nisn VARCHAR(20) UNIQUE NOT NULL,
    nis VARCHAR(20),
    full_name VARCHAR(255) NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Laki-laki', 'Perempuan')),
    place_of_birth VARCHAR(100),
    date_of_birth DATE,
    religion VARCHAR(50),
    address TEXT,
    phone VARCHAR(20),
    photo_url VARCHAR(255),
    class_id INTEGER,
    parent_id INTEGER REFERENCES users(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. DATA GURU/PTK
CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    nuptk VARCHAR(20) UNIQUE,
    nip VARCHAR(20),
    teacher_type VARCHAR(50) CHECK (teacher_type IN ('PNS', 'PPPK', 'GTT', 'PTT')),
    education_level VARCHAR(100),
    major VARCHAR(100),
    certification_year INTEGER,
    rank VARCHAR(50),
    appointment_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. KELAS & ROMBONGAN BELAJAR
CREATE TABLE classes (
    id SERIAL PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL, -- Contoh: "1A", "2B"
    academic_year VARCHAR(9) NOT NULL, -- Contoh: "2024/2025"
    semester INTEGER CHECK (semester IN (1, 2)),
    homeroom_teacher_id INTEGER REFERENCES teachers(id),
    total_students INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Update students table to reference classes
ALTER TABLE students ADD CONSTRAINT fk_class 
FOREIGN KEY (class_id) REFERENCES classes(id);

-- 5. MATA PELAJARAN
CREATE TABLE subjects (
    id SERIAL PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20),
    curriculum_type VARCHAR(50) DEFAULT 'Kurikulum Merdeka',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. JADWAL PELAJARAN
CREATE TABLE schedules (
    id SERIAL PRIMARY KEY,
    class_id INTEGER REFERENCES classes(id),
    subject_id INTEGER REFERENCES subjects(id),
    teacher_id INTEGER REFERENCES teachers(id),
    day_of_week VARCHAR(20) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    room VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 7. CAPAIAN PEMBELAJARAN (CP)
CREATE TABLE learning_achievements (
    id SERIAL PRIMARY KEY,
    subject_id INTEGER REFERENCES subjects(id),
    phase VARCHAR(10) NOT NULL, -- Contoh: "A", "B", "C" untuk SD
    element VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 8. ALUR TUJUAN PEMBELAJARAN (ATP)
CREATE TABLE learning_pathways (
    id SERIAL PRIMARY KEY,
    learning_achievement_id INTEGER REFERENCES learning_achievements(id),
    sequence_number INTEGER NOT NULL,
    learning_objective TEXT NOT NULL,
    estimated_duration INTEGER, -- dalam JP (Jam Pelajaran)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 9. MODUL AJAR DEEP LEARNING
CREATE TABLE teaching_modules (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    subject_id INTEGER REFERENCES subjects(id),
    class_id INTEGER REFERENCES classes(id),
    learning_pathway_id INTEGER REFERENCES learning_pathways(id),
    teacher_id INTEGER REFERENCES teachers(id),
    
    -- Deep Learning Components
    mindful_component TEXT,
    meaningful_component TEXT,
    joyful_component TEXT,
    
    -- Learning Design
    learning_objectives TEXT,
    learning_activities TEXT,
    assessment_plan TEXT,
    differentiation_strategy TEXT,
    
    -- Resources
    media_resources TEXT,
    pdf_url VARCHAR(255),
    
    status VARCHAR(50) DEFAULT 'draft' CHECK (status IN ('draft', 'review', 'approved', 'published')),
    version INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 10. ABSENSI SISWA
CREATE TABLE attendances (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(id),
    class_id INTEGER REFERENCES classes(id),
    attendance_date DATE NOT NULL,
    status VARCHAR(20) CHECK (status IN ('hadir', 'sakit', 'izin', 'alpha')),
    notes TEXT,
    recorded_by INTEGER REFERENCES teachers(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(student_id, attendance_date)
);

-- 11. PENILAIAN & NILAI SISWA
CREATE TABLE assessments (
    id SERIAL PRIMARY KEY,
    teaching_module_id INTEGER REFERENCES teaching_modules(id),
    assessment_type VARCHAR(50) CHECK (assessment_type IN ('formatif', 'sumatif', 'diagnostik')),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    max_score INTEGER DEFAULT 100,
    assessment_date DATE,
    created_by INTEGER REFERENCES teachers(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE student_scores (
    id SERIAL PRIMARY KEY,
    assessment_id INTEGER REFERENCES assessments(id),
    student_id INTEGER REFERENCES students(id),
    score DECIMAL(5,2) NOT NULL,
    grade VARCHAR(10),
    feedback TEXT,
    remedial_needed BOOLEAN DEFAULT FALSE,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(assessment_id, student_id)
);

-- 12. RAPOR
CREATE TABLE report_cards (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(id),
    academic_year VARCHAR(9) NOT NULL,
    semester INTEGER CHECK (semester IN (1, 2)),
    
    -- Academic scores
    academic_summary JSONB,
    
    -- Non-academic
    extracurricular JSONB,
    attitude_summary JSONB,
    
    -- Teacher notes
    homeroom_teacher_note TEXT,
    principal_note TEXT,
    
    is_published BOOLEAN DEFAULT FALSE,
    published_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 13. PRESTASI SISWA
CREATE TABLE student_achievements (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(id),
    achievement_name VARCHAR(255) NOT NULL,
    achievement_type VARCHAR(100), -- Akademik/Non-Akademik
    level VARCHAR(50), -- Sekolah/Kabupaten/Provinsi/Nasional/Internasional
    ranking VARCHAR(20),
    organizer VARCHAR(255),
    achievement_date DATE,
    certificate_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 14. KEUANGAN - BOS & RKAS
CREATE TABLE budget_plans (
    id SERIAL PRIMARY KEY,
    academic_year VARCHAR(9) NOT NULL,
    budget_type VARCHAR(50) CHECK (budget_type IN ('BOS', 'SPP', 'Lainnya')),
    category VARCHAR(100) NOT NULL,
    sub_category VARCHAR(100),
    planned_amount DECIMAL(15,2) NOT NULL,
    realized_amount DECIMAL(15,2) DEFAULT 0,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planned' CHECK (status IN ('planned', 'approved', 'in_progress', 'completed')),
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE financial_transactions (
    id SERIAL PRIMARY KEY,
    budget_plan_id INTEGER REFERENCES budget_plans(id),
    transaction_type VARCHAR(50) CHECK (transaction_type IN ('income', 'expense')),
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATE NOT NULL,
    description TEXT,
    receipt_url VARCHAR(255),
    approved_by INTEGER REFERENCES users(id),
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 15. SARANA & PRASARANA
CREATE TABLE facilities (
    id SERIAL PRIMARY KEY,
    facility_name VARCHAR(255) NOT NULL,
    facility_type VARCHAR(100) CHECK (facility_type IN ('gedung', 'ruangan', 'alat_peraga', 'buku', 'komputer', 'lainnya')),
    quantity INTEGER DEFAULT 1,
    condition VARCHAR(50) CHECK (condition IN ('baik', 'rusak_ringan', 'rusak_berat')),
    purchase_date DATE,
    purchase_price DECIMAL(15,2),
    location VARCHAR(100),
    responsible_person INTEGER REFERENCES teachers(id),
    last_maintenance DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 16. PERSURATAN
CREATE TABLE letters (
    id SERIAL PRIMARY KEY,
    letter_number VARCHAR(100) UNIQUE,
    letter_type VARCHAR(50) CHECK (letter_type IN ('masuk', 'keluar')),
    subject VARCHAR(255) NOT NULL,
    sender_receiver VARCHAR(255),
    letter_date DATE,
    received_sent_date DATE,
    content_summary TEXT,
    file_url VARCHAR(255),
    disposition JSONB,
    status VARCHAR(50) DEFAULT 'pending' CHECK (status IN ('pending', 'processed', 'archived')),
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 17. AUDIT TRAIL (KEAMANAN)
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100),
    record_id INTEGER,
    old_value JSONB,
    new_value JSONB,
    ip_address VARCHAR(50),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 18. REFLEKSI DEEP LEARNING
CREATE TABLE deep_learning_reflections (
    id SERIAL PRIMARY KEY,
    teaching_module_id INTEGER REFERENCES teaching_modules(id),
    teacher_id INTEGER REFERENCES teachers(id),
    reflection_date DATE NOT NULL,
    
    mindful_aspect TEXT,
    meaningful_aspect TEXT,
    joyful_aspect TEXT,
    
    student_engagement INTEGER CHECK (student_engagement BETWEEN 1 AND 5),
    challenges TEXT,
    improvements TEXT,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 19. PPDB (PENERIMAAN SISWA BARU)
CREATE TABLE ppdb_applications (
    id SERIAL PRIMARY KEY,
    applicant_name VARCHAR(255) NOT NULL,
    applicant_nisn VARCHAR(20),
    birth_date DATE,
    gender VARCHAR(10),
    parent_name VARCHAR(255),
    parent_phone VARCHAR(20),
    address TEXT,
    preferred_class VARCHAR(50),
    application_status VARCHAR(50) DEFAULT 'submitted' CHECK (status IN ('submitted', 'verified', 'accepted', 'rejected')),
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

-- 20. SKP (SASARAN KINERJA PEGAWAI)
CREATE TABLE employee_performance_goals (
    id SERIAL PRIMARY KEY,
    teacher_id INTEGER REFERENCES teachers(id),
    academic_year VARCHAR(9) NOT NULL,
    main_duties TEXT,
    target_behavior TEXT,
    expected_results TEXT,
    supervisor_id INTEGER REFERENCES teachers(id),
    evaluation_result TEXT,
    evaluation_score DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INDEXES FOR PERFORMANCE
CREATE INDEX idx_students_class ON students(class_id);
CREATE INDEX idx_attendances_date ON attendances(attendance_date);
CREATE INDEX idx_scores_student ON student_scores(student_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_created ON audit_logs(created_at);

-- ============================================
-- SEED DATA AWAL
-- ============================================

-- Insert default administrator user
INSERT INTO users (username, email, password_hash, full_name, role) 
VALUES ('admin', 'admin@sims.sch.id', '$2b$10$default_hash_change_in_production', 'Administrator Sistem', 'administrator');

-- Insert sample subjects for Kurikulum Merdeka SD
INSERT INTO subjects (subject_name, subject_code) VALUES
('Pendidikan Pancasila', 'PP'),
('Bahasa Indonesia', 'BINDO'),
('Matematika', 'MTK'),
('Ilmu Pengetahuan Alam dan Sosial', 'IPAS'),
('Pendidikan Agama dan Budi Pekerti', 'AGAMA'),
('Seni dan Budaya', 'SENBUD'),
('Pendidikan Jasmani Olahraga dan Kesehatan', 'PJOK'),
('Muatan Lokal', 'MULOK');
