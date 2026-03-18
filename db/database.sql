-- ============================================================================
-- المستودع الرقمي الجامعي الذكي - Smart University Digital Repository
-- جامعة الشهيد حمه لخضر - الوادي | University of El Oued
-- ============================================================================
-- ملف مخطط قاعدة البيانات (Database Schema)
-- الإصدار: 1.0
-- التاريخ: 2026-03-18
-- المحرك: PostgreSQL 15+ / MySQL 8+ / SQLite 3.35+
-- الترميز: UTF-8 (لدعم اللغة العربية)
-- ============================================================================

-- ============================================================================
-- 1. إعدادات أولية
-- ============================================================================

-- تعيين الترميز (PostgreSQL)
-- SET client_encoding = 'UTF8';

-- إنشاء قاعدة البيانات (يتم تنفيذه يدوياً)
-- CREATE DATABASE smart_repository
--   WITH ENCODING = 'UTF8'
--   LC_COLLATE = 'ar_DZ.UTF-8'
--   LC_CTYPE = 'ar_DZ.UTF-8';

-- ============================================================================
-- 2. حذف الجداول القديمة (إن وجدت) - بالترتيب العكسي لتجنب مشاكل المفاتيح الخارجية
-- ============================================================================

DROP TABLE IF EXISTS activity_logs CASCADE;
DROP TABLE IF EXISTS notifications CASCADE;
DROP TABLE IF EXISTS bookmarks CASCADE;
DROP TABLE IF EXISTS document_reviews CASCADE;
DROP TABLE IF EXISTS document_statistics CASCADE;
DROP TABLE IF EXISTS document_keywords CASCADE;
DROP TABLE IF EXISTS keywords CASCADE;
DROP TABLE IF EXISTS documents CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS specializations CASCADE;
DROP TABLE IF EXISTS faculties CASCADE;
DROP TABLE IF EXISTS settings CASCADE;
DROP TABLE IF EXISTS academic_years CASCADE;

-- ============================================================================
-- 3. جدول الإعدادات العامة (settings)
-- ============================================================================

CREATE TABLE settings (
    id              TEXT PRIMARY KEY DEFAULT 'config-001',
    site_name_ar    TEXT NOT NULL DEFAULT 'المستودع الرقمي الجامعي الذكي',
    site_name_en    TEXT NOT NULL DEFAULT 'Smart University Digital Repository',
    university_ar   TEXT NOT NULL DEFAULT 'جامعة الشهيد حمه لخضر - الوادي',
    university_en   TEXT NOT NULL DEFAULT 'University of Hamma Lakhdar - El Oued',
    site_logo       TEXT DEFAULT 'images/logo.png',
    primary_color   TEXT DEFAULT '#2E7D6F',
    secondary_color TEXT DEFAULT '#B8860B',
    contact_email   TEXT DEFAULT 'repository@univ-eloued.dz',
    contact_phone   TEXT DEFAULT '+213 32 22 41 62',
    address_ar      TEXT DEFAULT 'طريق المقارين ص.ب 789 الوادي 39000 الجزائر',
    address_en      TEXT DEFAULT 'Route de Meggarine B.P 789 El Oued 39000 Algeria',
    maintenance_mode BOOLEAN DEFAULT FALSE,
    allow_registration BOOLEAN DEFAULT TRUE,
    require_approval BOOLEAN DEFAULT TRUE,
    max_upload_size INTEGER DEFAULT 52428800, -- 50MB بالبايت
    allowed_formats TEXT DEFAULT 'pdf,doc,docx',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================
-- 4. جدول السنوات الجامعية (academic_years)
-- ============================================================================

CREATE TABLE academic_years (
    id          TEXT PRIMARY KEY,
    year_label  TEXT NOT NULL UNIQUE,           -- مثال: '2024/2025'
    start_date  DATE,
    end_date    DATE,
    is_current  BOOLEAN DEFAULT FALSE,
    is_active   BOOLEAN DEFAULT TRUE,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================
-- 5. جدول الكليات (faculties)
-- ============================================================================

CREATE TABLE faculties (
    id          TEXT PRIMARY KEY,               -- مثال: 'fac-tech'
    name_ar     TEXT NOT NULL,                  -- الاسم بالعربية
    name_en     TEXT,                           -- الاسم بالإنجليزية
    name_fr     TEXT,                           -- الاسم بالفرنسية
    icon        TEXT DEFAULT 'fa-university',   -- أيقونة Font Awesome
    color       TEXT DEFAULT '#2E7D6F',         -- لون الكلية
    description TEXT,                           -- وصف مختصر
    dean_name   TEXT,                           -- اسم العميد
    email       TEXT,                           -- بريد الكلية
    phone       TEXT,                           -- هاتف الكلية
    doc_count   INTEGER DEFAULT 0,             -- عدد الوثائق (يتم تحديثه تلقائياً)
    sort_order  INTEGER DEFAULT 0,             -- ترتيب العرض
    is_active   BOOLEAN DEFAULT TRUE,          -- حالة النشاط
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================
-- 6. جدول التخصصات (specializations)
-- ============================================================================

CREATE TABLE specializations (
    id          TEXT PRIMARY KEY,               -- مثال: 'sp-mech'
    name_ar     TEXT NOT NULL,                  -- الاسم بالعربية
    name_en     TEXT,                           -- الاسم بالإنجليزية
    name_fr     TEXT,                           -- الاسم بالفرنسية
    faculty_id  TEXT NOT NULL,                  -- معرف الكلية
    code        TEXT,                           -- رمز التخصص
    description TEXT,                           -- وصف التخصص
    doc_count   INTEGER DEFAULT 0,             -- عدد الوثائق
    sort_order  INTEGER DEFAULT 0,             -- ترتيب العرض
    is_active   BOOLEAN DEFAULT TRUE,          -- حالة النشاط
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- العلاقات
    CONSTRAINT fk_specialization_faculty
        FOREIGN KEY (faculty_id)
        REFERENCES faculties(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================================
-- 7. جدول المستخدمين (users)
-- ============================================================================

CREATE TABLE users (
    id                  TEXT PRIMARY KEY,               -- UUID
    full_name           TEXT NOT NULL,                  -- الاسم الكامل
    email               TEXT NOT NULL UNIQUE,           -- البريد الإلكتروني (فريد)
    password_hash       TEXT NOT NULL,                  -- كلمة المرور (مشفرة bcrypt)
    role                TEXT NOT NULL DEFAULT 'student',-- الدور
    faculty_id          TEXT,                           -- معرف الكلية
    specialization_id   TEXT,                           -- معرف التخصص
    avatar              TEXT,                           -- صورة الملف الشخصي
    bio                 TEXT,                           -- نبذة شخصية
    phone               TEXT,                           -- رقم الهاتف
    student_id          TEXT,                           -- الرقم الجامعي
    academic_level      TEXT,                           -- المستوى الأكاديمي
    is_active           BOOLEAN DEFAULT TRUE,           -- حالة الحساب
    is_verified         BOOLEAN DEFAULT FALSE,          -- تم التحقق من البريد
    last_login          TIMESTAMP,                      -- آخر تسجيل دخول
    login_count         INTEGER DEFAULT 0,              -- عدد مرات الدخول
    preferences         TEXT,                           -- تفضيلات المستخدم (JSON)
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- القيود
    CONSTRAINT chk_user_role
        CHECK (role IN ('student', 'supervisor', 'admin', 'طالب', 'مشرف', 'مدير')),
    CONSTRAINT chk_academic_level
        CHECK (academic_level IS NULL OR academic_level IN ('ليسانس', 'ماستر', 'دكتوراه', 'أستاذ', 'Bachelor', 'Master', 'PhD', 'Professor')),

    -- العلاقات
    CONSTRAINT fk_user_faculty
        FOREIGN KEY (faculty_id)
        REFERENCES faculties(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_user_specialization
        FOREIGN KEY (specialization_id)
        REFERENCES specializations(id)
        ON DELETE SET NULL
);

-- ============================================================================
-- 8. جدول الوثائق (documents)
-- ============================================================================

CREATE TABLE documents (
    id                  TEXT PRIMARY KEY,               -- UUID
    title               TEXT NOT NULL,                  -- العنوان
    abstract            TEXT,                           -- الملخص
    author              TEXT NOT NULL,                  -- المؤلف
    co_authors          TEXT,                           -- المؤلفون المشاركون (JSON array)
    supervisor          TEXT,                           -- المشرف
    co_supervisor       TEXT,                           -- المشرف المساعد
    faculty_id          TEXT NOT NULL,                  -- معرف الكلية
    specialization_id   TEXT,                           -- معرف التخصص
    level               TEXT NOT NULL,                  -- المستوى الأكاديمي
    doc_type            TEXT NOT NULL,                  -- نوع الوثيقة
    year                TEXT,                           -- السنة الجامعية
    academic_year_id    TEXT,                           -- معرف السنة الجامعية
    language            TEXT DEFAULT 'العربية',          -- لغة الوثيقة
    pages               INTEGER DEFAULT 0,             -- عدد الصفحات
    pdf_url             TEXT,                           -- رابط ملف PDF
    pdf_size            INTEGER,                        -- حجم الملف بالبايت
    thumbnail_url       TEXT,                           -- صورة مصغرة
    university          TEXT DEFAULT 'جامعة الشهيد حمه لخضر - الوادي',
    defense_date        DATE,                           -- تاريخ المناقشة
    committee_members   TEXT,                           -- أعضاء لجنة المناقشة (JSON)
    grade               TEXT,                           -- التقدير
    doi                 TEXT,                           -- المعرف الرقمي للوثيقة
    issn                TEXT,                           -- ISSN (للمقالات)
    isbn                TEXT,                           -- ISBN (للكتب)
    journal_name        TEXT,                           -- اسم المجلة (للمقالات)
    conference_name     TEXT,                           -- اسم المؤتمر
    
    -- إحصائيات
    downloads           INTEGER DEFAULT 0,             -- عدد التحميلات
    views               INTEGER DEFAULT 0,             -- عدد المشاهدات
    
    -- حالة النشر
    status              TEXT DEFAULT 'draft',           -- حالة الوثيقة
    submitted_by        TEXT,                           -- مرفوع من قبل
    reviewed_by         TEXT,                           -- مراجع من قبل
    approved_by         TEXT,                           -- معتمد من قبل
    rejected_reason     TEXT,                           -- سبب الرفض
    published_at        TIMESTAMP,                      -- تاريخ النشر
    
    -- بيانات AI المستقبلية
    ai_summary          TEXT,                           -- ملخص تلقائي AI
    ai_keywords         TEXT,                           -- كلمات مفتاحية AI (JSON)
    ai_category         TEXT,                           -- تصنيف AI
    embedding_vector    TEXT,                           -- متجه التضمين للبحث الدلالي (JSON)
    similarity_score    REAL,                           -- درجة التشابه
    
    -- طوابع الوقت
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at          TIMESTAMP,                      -- حذف ناعم

    -- القيود
    CONSTRAINT chk_doc_level
        CHECK (level IN ('ليسانس', 'ماستر', 'دكتوراه', 'Bachelor', 'Master', 'PhD')),
    CONSTRAINT chk_doc_type
        CHECK (doc_type IN ('مذكرة', 'أطروحة', 'مقال علمي', 'تقرير', 'كتاب', 'محاضرة',
                            'memoir', 'thesis', 'article', 'report', 'book', 'lecture')),
    CONSTRAINT chk_doc_status
        CHECK (status IN ('draft', 'pending_review', 'under_review', 'approved', 'published', 
                          'rejected', 'archived',
                          'مسودة', 'قيد المراجعة', 'تحت المراجعة', 'معتمد', 'منشور', 'مرفوض', 'مؤرشف')),
    CONSTRAINT chk_doc_language
        CHECK (language IN ('العربية', 'الفرنسية', 'الإنجليزية', 'Arabic', 'French', 'English')),

    -- العلاقات
    CONSTRAINT fk_doc_faculty
        FOREIGN KEY (faculty_id)
        REFERENCES faculties(id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_doc_specialization
        FOREIGN KEY (specialization_id)
        REFERENCES specializations(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_doc_academic_year
        FOREIGN KEY (academic_year_id)
        REFERENCES academic_years(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_doc_submitter
        FOREIGN KEY (submitted_by)
        REFERENCES users(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_doc_reviewer
        FOREIGN KEY (reviewed_by)
        REFERENCES users(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_doc_approver
        FOREIGN KEY (approved_by)
        REFERENCES users(id)
        ON DELETE SET NULL
);

-- ============================================================================
-- 9. جدول الكلمات المفتاحية (keywords)
-- ============================================================================

CREATE TABLE keywords (
    id          TEXT PRIMARY KEY,
    keyword_ar  TEXT NOT NULL,                  -- الكلمة بالعربية
    keyword_en  TEXT,                           -- الكلمة بالإنجليزية
    keyword_fr  TEXT,                           -- الكلمة بالفرنسية
    usage_count INTEGER DEFAULT 0,             -- عدد الاستخدام
    category    TEXT,                           -- فئة الكلمة المفتاحية
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================
-- 10. جدول العلاقة بين الوثائق والكلمات المفتاحية (document_keywords)
-- ============================================================================

CREATE TABLE document_keywords (
    id          TEXT PRIMARY KEY,
    document_id TEXT NOT NULL,
    keyword_id  TEXT NOT NULL,
    relevance   REAL DEFAULT 1.0,              -- درجة الصلة (0-1)
    is_auto     BOOLEAN DEFAULT FALSE,         -- تم إنشاؤها تلقائياً بـ AI
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- منع التكرار
    CONSTRAINT uq_doc_keyword UNIQUE (document_id, keyword_id),

    -- العلاقات
    CONSTRAINT fk_dk_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_dk_keyword
        FOREIGN KEY (keyword_id)
        REFERENCES keywords(id)
        ON DELETE CASCADE
);

-- ============================================================================
-- 11. جدول إحصائيات الوثائق التفصيلية (document_statistics)
-- ============================================================================

CREATE TABLE document_statistics (
    id              TEXT PRIMARY KEY,
    document_id     TEXT NOT NULL,
    stat_date       DATE NOT NULL,                 -- تاريخ الإحصائية
    views_count     INTEGER DEFAULT 0,             -- المشاهدات في هذا اليوم
    downloads_count INTEGER DEFAULT 0,             -- التحميلات في هذا اليوم
    unique_visitors INTEGER DEFAULT 0,             -- الزوار الفريدون
    source          TEXT,                          -- مصدر الزيارة (direct, search, referral)
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- منع التكرار
    CONSTRAINT uq_doc_stat_date UNIQUE (document_id, stat_date),

    -- العلاقات
    CONSTRAINT fk_stat_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE
);

-- ============================================================================
-- 12. جدول مراجعات الوثائق (document_reviews)
-- ============================================================================

CREATE TABLE document_reviews (
    id              TEXT PRIMARY KEY,
    document_id     TEXT NOT NULL,
    reviewer_id     TEXT NOT NULL,
    status          TEXT NOT NULL DEFAULT 'pending',   -- حالة المراجعة
    comments        TEXT,                              -- ملاحظات المراجع
    rating          INTEGER,                           -- تقييم (1-5)
    review_type     TEXT DEFAULT 'content',            -- نوع المراجعة
    reviewed_at     TIMESTAMP,                         -- تاريخ المراجعة
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- القيود
    CONSTRAINT chk_review_status
        CHECK (status IN ('pending', 'approved', 'rejected', 'revision_needed',
                          'معلقة', 'مقبولة', 'مرفوضة', 'تحتاج مراجعة')),
    CONSTRAINT chk_review_rating
        CHECK (rating IS NULL OR (rating >= 1 AND rating <= 5)),
    CONSTRAINT chk_review_type
        CHECK (review_type IN ('content', 'format', 'plagiarism', 'final',
                                'محتوى', 'تنسيق', 'سرقة علمية', 'نهائية')),

    -- العلاقات
    CONSTRAINT fk_review_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_review_reviewer
        FOREIGN KEY (reviewer_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);

-- ============================================================================
-- 13. جدول المفضلات / الإشارات المرجعية (bookmarks)
-- ============================================================================

CREATE TABLE bookmarks (
    id          TEXT PRIMARY KEY,
    user_id     TEXT NOT NULL,
    document_id TEXT NOT NULL,
    notes       TEXT,                           -- ملاحظات المستخدم
    folder      TEXT DEFAULT 'عام',             -- مجلد التصنيف
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- منع التكرار
    CONSTRAINT uq_user_bookmark UNIQUE (user_id, document_id),

    -- العلاقات
    CONSTRAINT fk_bookmark_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_bookmark_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE
);

-- ============================================================================
-- 14. جدول الإشعارات (notifications)
-- ============================================================================

CREATE TABLE notifications (
    id          TEXT PRIMARY KEY,
    user_id     TEXT NOT NULL,
    title       TEXT NOT NULL,
    message     TEXT NOT NULL,
    type        TEXT DEFAULT 'info',            -- نوع الإشعار
    link        TEXT,                           -- رابط ذو صلة
    is_read     BOOLEAN DEFAULT FALSE,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- القيود
    CONSTRAINT chk_notification_type
        CHECK (type IN ('info', 'success', 'warning', 'error',
                        'new_document', 'review_update', 'system',
                        'إعلام', 'نجاح', 'تحذير', 'خطأ',
                        'وثيقة جديدة', 'تحديث مراجعة', 'نظام')),

    -- العلاقات
    CONSTRAINT fk_notification_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);

-- ============================================================================
-- 15. جدول سجل النشاطات (activity_logs)
-- ============================================================================

CREATE TABLE activity_logs (
    id          TEXT PRIMARY KEY,
    user_id     TEXT,                           -- المستخدم (null للزوار)
    action      TEXT NOT NULL,                  -- نوع الإجراء
    entity_type TEXT,                           -- نوع الكيان (document, user, faculty, etc.)
    entity_id   TEXT,                           -- معرف الكيان
    details     TEXT,                           -- تفاصيل إضافية (JSON)
    ip_address  TEXT,                           -- عنوان IP
    user_agent  TEXT,                           -- معلومات المتصفح
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- القيود
    CONSTRAINT chk_log_action
        CHECK (action IN (
            'login', 'logout', 'register',
            'view_document', 'download_document', 'search',
            'create_document', 'update_document', 'delete_document',
            'approve_document', 'reject_document', 'archive_document',
            'create_user', 'update_user', 'delete_user',
            'update_settings', 'export_data',
            'تسجيل دخول', 'تسجيل خروج', 'تسجيل حساب',
            'عرض وثيقة', 'تحميل وثيقة', 'بحث',
            'إنشاء وثيقة', 'تعديل وثيقة', 'حذف وثيقة',
            'اعتماد وثيقة', 'رفض وثيقة', 'أرشفة وثيقة'
        )),

    -- العلاقات
    CONSTRAINT fk_log_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE SET NULL
);

-- ============================================================================
-- 16. الفهارس (Indexes) - لتحسين الأداء
-- ============================================================================

-- فهارس الكليات
CREATE INDEX idx_faculties_active ON faculties(is_active);
CREATE INDEX idx_faculties_sort ON faculties(sort_order);

-- فهارس التخصصات
CREATE INDEX idx_specializations_faculty ON specializations(faculty_id);
CREATE INDEX idx_specializations_active ON specializations(is_active);

-- فهارس المستخدمين
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_faculty ON users(faculty_id);
CREATE INDEX idx_users_specialization ON users(specialization_id);
CREATE INDEX idx_users_active ON users(is_active);

-- فهارس الوثائق (الأكثر أهمية)
CREATE INDEX idx_documents_faculty ON documents(faculty_id);
CREATE INDEX idx_documents_specialization ON documents(specialization_id);
CREATE INDEX idx_documents_level ON documents(level);
CREATE INDEX idx_documents_type ON documents(doc_type);
CREATE INDEX idx_documents_year ON documents(year);
CREATE INDEX idx_documents_status ON documents(status);
CREATE INDEX idx_documents_language ON documents(language);
CREATE INDEX idx_documents_author ON documents(author);
CREATE INDEX idx_documents_supervisor ON documents(supervisor);
CREATE INDEX idx_documents_downloads ON documents(downloads DESC);
CREATE INDEX idx_documents_views ON documents(views DESC);
CREATE INDEX idx_documents_created ON documents(created_at DESC);
CREATE INDEX idx_documents_published ON documents(published_at DESC);
CREATE INDEX idx_documents_deleted ON documents(deleted_at);
CREATE INDEX idx_documents_submitted_by ON documents(submitted_by);

-- فهرس مركب للبحث المتقدم
CREATE INDEX idx_documents_browse ON documents(faculty_id, specialization_id, level, doc_type, year, status);

-- فهرس النص الكامل (PostgreSQL فقط)
-- CREATE INDEX idx_documents_fulltext ON documents USING gin(
--     to_tsvector('arabic', coalesce(title, '') || ' ' || coalesce(abstract, '') || ' ' || coalesce(author, ''))
-- );

-- فهارس الكلمات المفتاحية
CREATE INDEX idx_keywords_ar ON keywords(keyword_ar);
CREATE INDEX idx_keywords_usage ON keywords(usage_count DESC);
CREATE INDEX idx_doc_keywords_doc ON document_keywords(document_id);
CREATE INDEX idx_doc_keywords_key ON document_keywords(keyword_id);

-- فهارس الإحصائيات
CREATE INDEX idx_doc_stats_doc ON document_statistics(document_id);
CREATE INDEX idx_doc_stats_date ON document_statistics(stat_date);

-- فهارس المراجعات
CREATE INDEX idx_reviews_doc ON document_reviews(document_id);
CREATE INDEX idx_reviews_reviewer ON document_reviews(reviewer_id);
CREATE INDEX idx_reviews_status ON document_reviews(status);

-- فهارس المفضلات
CREATE INDEX idx_bookmarks_user ON bookmarks(user_id);
CREATE INDEX idx_bookmarks_doc ON bookmarks(document_id);

-- فهارس الإشعارات
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_read ON notifications(is_read);
CREATE INDEX idx_notifications_created ON notifications(created_at DESC);

-- فهارس سجل النشاطات
CREATE INDEX idx_logs_user ON activity_logs(user_id);
CREATE INDEX idx_logs_action ON activity_logs(action);
CREATE INDEX idx_logs_entity ON activity_logs(entity_type, entity_id);
CREATE INDEX idx_logs_created ON activity_logs(created_at DESC);

-- ============================================================================
-- 17. المشاهدات (Views) - استعلامات مسبقة التجهيز
-- ============================================================================

-- عرض الوثائق مع بيانات الكلية والتخصص
CREATE VIEW v_documents_full AS
SELECT 
    d.*,
    f.name_ar AS faculty_name_ar,
    f.name_en AS faculty_name_en,
    f.icon AS faculty_icon,
    f.color AS faculty_color,
    s.name_ar AS specialization_name_ar,
    s.name_en AS specialization_name_en,
    u_sub.full_name AS submitter_name,
    u_rev.full_name AS reviewer_name
FROM documents d
LEFT JOIN faculties f ON d.faculty_id = f.id
LEFT JOIN specializations s ON d.specialization_id = s.id
LEFT JOIN users u_sub ON d.submitted_by = u_sub.id
LEFT JOIN users u_rev ON d.reviewed_by = u_rev.id
WHERE d.deleted_at IS NULL;

-- عرض الوثائق المنشورة فقط (للعرض العام)
CREATE VIEW v_published_documents AS
SELECT * FROM v_documents_full
WHERE status IN ('published', 'منشور');

-- عرض إحصائيات الكليات
CREATE VIEW v_faculty_stats AS
SELECT 
    f.id,
    f.name_ar,
    f.name_en,
    f.icon,
    f.color,
    COUNT(d.id) AS total_documents,
    COALESCE(SUM(d.views), 0) AS total_views,
    COALESCE(SUM(d.downloads), 0) AS total_downloads,
    COUNT(DISTINCT d.author) AS unique_authors,
    COUNT(DISTINCT s.id) AS specialization_count
FROM faculties f
LEFT JOIN documents d ON f.id = d.faculty_id AND d.deleted_at IS NULL
LEFT JOIN specializations s ON f.id = s.faculty_id AND s.is_active = TRUE
WHERE f.is_active = TRUE
GROUP BY f.id, f.name_ar, f.name_en, f.icon, f.color;

-- عرض إحصائيات التخصصات
CREATE VIEW v_specialization_stats AS
SELECT 
    s.id,
    s.name_ar,
    s.name_en,
    s.faculty_id,
    f.name_ar AS faculty_name_ar,
    COUNT(d.id) AS total_documents,
    COALESCE(SUM(d.views), 0) AS total_views,
    COALESCE(SUM(d.downloads), 0) AS total_downloads
FROM specializations s
LEFT JOIN faculties f ON s.faculty_id = f.id
LEFT JOIN documents d ON s.id = d.specialization_id AND d.deleted_at IS NULL
WHERE s.is_active = TRUE
GROUP BY s.id, s.name_ar, s.name_en, s.faculty_id, f.name_ar;

-- عرض الإحصائيات العامة للمنصة
CREATE VIEW v_platform_stats AS
SELECT 
    (SELECT COUNT(*) FROM documents WHERE deleted_at IS NULL) AS total_documents,
    (SELECT COUNT(*) FROM documents WHERE status IN ('published', 'منشور') AND deleted_at IS NULL) AS published_documents,
    (SELECT COUNT(*) FROM documents WHERE status IN ('pending_review', 'under_review', 'قيد المراجعة', 'تحت المراجعة') AND deleted_at IS NULL) AS pending_documents,
    (SELECT COALESCE(SUM(views), 0) FROM documents WHERE deleted_at IS NULL) AS total_views,
    (SELECT COALESCE(SUM(downloads), 0) FROM documents WHERE deleted_at IS NULL) AS total_downloads,
    (SELECT COUNT(*) FROM users WHERE is_active = TRUE) AS total_users,
    (SELECT COUNT(*) FROM users WHERE role IN ('student', 'طالب') AND is_active = TRUE) AS student_count,
    (SELECT COUNT(*) FROM users WHERE role IN ('supervisor', 'مشرف') AND is_active = TRUE) AS supervisor_count,
    (SELECT COUNT(*) FROM users WHERE role IN ('admin', 'مدير') AND is_active = TRUE) AS admin_count,
    (SELECT COUNT(*) FROM faculties WHERE is_active = TRUE) AS faculty_count,
    (SELECT COUNT(*) FROM specializations WHERE is_active = TRUE) AS specialization_count,
    (SELECT COUNT(DISTINCT keyword_id) FROM document_keywords) AS keyword_count;

-- عرض أكثر الوثائق تحميلاً
CREATE VIEW v_top_downloaded AS
SELECT * FROM v_documents_full
WHERE status IN ('published', 'منشور')
ORDER BY downloads DESC
LIMIT 20;

-- عرض أحدث الوثائق
CREATE VIEW v_latest_documents AS
SELECT * FROM v_documents_full
WHERE status IN ('published', 'منشور')
ORDER BY created_at DESC
LIMIT 20;

-- عرض الكلمات المفتاحية الشائعة
CREATE VIEW v_popular_keywords AS
SELECT 
    k.id,
    k.keyword_ar,
    k.keyword_en,
    k.usage_count,
    COUNT(dk.document_id) AS doc_count
FROM keywords k
LEFT JOIN document_keywords dk ON k.id = dk.keyword_id
GROUP BY k.id, k.keyword_ar, k.keyword_en, k.usage_count
ORDER BY doc_count DESC
LIMIT 50;

-- ============================================================================
-- 18. الإجراءات المخزنة / المشغلات (Triggers)
-- ============================================================================

-- ملاحظة: الصيغة التالية لـ PostgreSQL. يمكن تعديلها لـ MySQL أو SQLite

-- تحديث حقل updated_at تلقائياً
-- PostgreSQL:
-- CREATE OR REPLACE FUNCTION update_updated_at()
-- RETURNS TRIGGER AS $$
-- BEGIN
--     NEW.updated_at = CURRENT_TIMESTAMP;
--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;

-- CREATE TRIGGER trg_faculties_updated BEFORE UPDATE ON faculties
--     FOR EACH ROW EXECUTE FUNCTION update_updated_at();
-- CREATE TRIGGER trg_specializations_updated BEFORE UPDATE ON specializations
--     FOR EACH ROW EXECUTE FUNCTION update_updated_at();
-- CREATE TRIGGER trg_users_updated BEFORE UPDATE ON users
--     FOR EACH ROW EXECUTE FUNCTION update_updated_at();
-- CREATE TRIGGER trg_documents_updated BEFORE UPDATE ON documents
--     FOR EACH ROW EXECUTE FUNCTION update_updated_at();
-- CREATE TRIGGER trg_settings_updated BEFORE UPDATE ON settings
--     FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- تحديث عدد الوثائق في الكلية تلقائياً
-- CREATE OR REPLACE FUNCTION update_faculty_doc_count()
-- RETURNS TRIGGER AS $$
-- BEGIN
--     UPDATE faculties SET doc_count = (
--         SELECT COUNT(*) FROM documents 
--         WHERE faculty_id = COALESCE(NEW.faculty_id, OLD.faculty_id) 
--         AND deleted_at IS NULL
--         AND status IN ('published', 'منشور')
--     ) WHERE id = COALESCE(NEW.faculty_id, OLD.faculty_id);
--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;

-- CREATE TRIGGER trg_doc_faculty_count AFTER INSERT OR UPDATE OR DELETE ON documents
--     FOR EACH ROW EXECUTE FUNCTION update_faculty_doc_count();

-- تحديث عدد الوثائق في التخصص تلقائياً
-- CREATE OR REPLACE FUNCTION update_spec_doc_count()
-- RETURNS TRIGGER AS $$
-- BEGIN
--     IF NEW.specialization_id IS NOT NULL THEN
--         UPDATE specializations SET doc_count = (
--             SELECT COUNT(*) FROM documents 
--             WHERE specialization_id = NEW.specialization_id 
--             AND deleted_at IS NULL
--             AND status IN ('published', 'منشور')
--         ) WHERE id = NEW.specialization_id;
--     END IF;
--     IF OLD.specialization_id IS NOT NULL AND OLD.specialization_id != COALESCE(NEW.specialization_id, '') THEN
--         UPDATE specializations SET doc_count = (
--             SELECT COUNT(*) FROM documents 
--             WHERE specialization_id = OLD.specialization_id 
--             AND deleted_at IS NULL
--             AND status IN ('published', 'منشور')
--         ) WHERE id = OLD.specialization_id;
--     END IF;
--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;

-- CREATE TRIGGER trg_doc_spec_count AFTER INSERT OR UPDATE OR DELETE ON documents
--     FOR EACH ROW EXECUTE FUNCTION update_spec_doc_count();

-- ============================================================================
-- 19. مخطط العلاقات (Entity Relationship Summary)
-- ============================================================================
--
-- faculties (1) ──────── (N) specializations
-- faculties (1) ──────── (N) documents
-- faculties (1) ──────── (N) users
-- specializations (1) ── (N) documents
-- specializations (1) ── (N) users
-- users (1) ──────────── (N) documents (submitted_by)
-- users (1) ──────────── (N) document_reviews
-- users (1) ──────────── (N) bookmarks
-- users (1) ──────────── (N) notifications
-- users (1) ──────────── (N) activity_logs
-- documents (1) ──────── (N) document_keywords ── (1) keywords
-- documents (1) ──────── (N) document_statistics
-- documents (1) ──────── (N) document_reviews
-- documents (1) ──────── (N) bookmarks
-- academic_years (1) ── (N) documents
--
-- ============================================================================

-- ============================================================================
-- نهاية ملف المخطط
-- ============================================================================
