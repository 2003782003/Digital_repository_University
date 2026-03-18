-- ============================================================================
-- المستودع الرقمي الجامعي الذكي - مخطط العلاقات (ER Diagram)
-- ============================================================================
-- يمكن استخدام هذا الملف مع أدوات مثل dbdiagram.io أو Mermaid
-- ============================================================================

-- ============================================================================
-- صيغة dbdiagram.io (DBML)
-- انسخ والصق في https://dbdiagram.io/
-- ============================================================================

/*
Table settings {
  id text [pk]
  site_name_ar text [not null]
  site_name_en text
  university_ar text [not null]
  university_en text
  primary_color text
  secondary_color text
  contact_email text
  maintenance_mode boolean
  created_at timestamp
  updated_at timestamp
}

Table academic_years {
  id text [pk]
  year_label text [unique, not null]
  start_date date
  end_date date
  is_current boolean
  is_active boolean
}

Table faculties {
  id text [pk]
  name_ar text [not null]
  name_en text
  name_fr text
  icon text
  color text
  description text
  dean_name text
  doc_count integer
  sort_order integer
  is_active boolean
  created_at timestamp
  updated_at timestamp
}

Table specializations {
  id text [pk]
  name_ar text [not null]
  name_en text
  name_fr text
  faculty_id text [not null, ref: > faculties.id]
  code text
  description text
  doc_count integer
  sort_order integer
  is_active boolean
  created_at timestamp
  updated_at timestamp
}

Table users {
  id text [pk]
  full_name text [not null]
  email text [unique, not null]
  password_hash text [not null]
  role text [not null, note: 'student/supervisor/admin']
  faculty_id text [ref: > faculties.id]
  specialization_id text [ref: > specializations.id]
  avatar text
  bio text
  phone text
  student_id text
  academic_level text
  is_active boolean
  is_verified boolean
  last_login timestamp
  login_count integer
  created_at timestamp
  updated_at timestamp
}

Table documents {
  id text [pk]
  title text [not null]
  abstract text
  author text [not null]
  co_authors text [note: 'JSON array']
  supervisor text
  co_supervisor text
  faculty_id text [not null, ref: > faculties.id]
  specialization_id text [ref: > specializations.id]
  level text [not null, note: 'ليسانس/ماستر/دكتوراه']
  doc_type text [not null, note: 'مذكرة/أطروحة/مقال/تقرير']
  year text
  academic_year_id text [ref: > academic_years.id]
  language text
  pages integer
  pdf_url text
  pdf_size integer
  university text
  downloads integer
  views integer
  status text [note: 'draft/pending/published/archived']
  submitted_by text [ref: > users.id]
  reviewed_by text [ref: > users.id]
  approved_by text [ref: > users.id]
  rejected_reason text
  published_at timestamp
  ai_summary text
  ai_keywords text
  embedding_vector text
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp
}

Table keywords {
  id text [pk]
  keyword_ar text [not null]
  keyword_en text
  keyword_fr text
  usage_count integer
  category text
  created_at timestamp
}

Table document_keywords {
  id text [pk]
  document_id text [not null, ref: > documents.id]
  keyword_id text [not null, ref: > keywords.id]
  relevance real
  is_auto boolean
  created_at timestamp

  indexes {
    (document_id, keyword_id) [unique]
  }
}

Table document_statistics {
  id text [pk]
  document_id text [not null, ref: > documents.id]
  stat_date date [not null]
  views_count integer
  downloads_count integer
  unique_visitors integer
  source text
  created_at timestamp
}

Table document_reviews {
  id text [pk]
  document_id text [not null, ref: > documents.id]
  reviewer_id text [not null, ref: > users.id]
  status text [not null, note: 'pending/approved/rejected']
  comments text
  rating integer
  review_type text
  reviewed_at timestamp
  created_at timestamp
  updated_at timestamp
}

Table bookmarks {
  id text [pk]
  user_id text [not null, ref: > users.id]
  document_id text [not null, ref: > documents.id]
  notes text
  folder text
  created_at timestamp

  indexes {
    (user_id, document_id) [unique]
  }
}

Table notifications {
  id text [pk]
  user_id text [not null, ref: > users.id]
  title text [not null]
  message text [not null]
  type text
  link text
  is_read boolean
  created_at timestamp
}

Table activity_logs {
  id text [pk]
  user_id text [ref: > users.id]
  action text [not null]
  entity_type text
  entity_id text
  details text [note: 'JSON']
  ip_address text
  user_agent text
  created_at timestamp
}
*/

-- ============================================================================
-- صيغة Mermaid (لعرض في GitHub/Markdown)
-- ============================================================================

/*
```mermaid
erDiagram
    FACULTIES ||--o{ SPECIALIZATIONS : "has"
    FACULTIES ||--o{ DOCUMENTS : "contains"
    FACULTIES ||--o{ USERS : "belongs to"
    
    SPECIALIZATIONS ||--o{ DOCUMENTS : "contains"
    SPECIALIZATIONS ||--o{ USERS : "studies"
    
    USERS ||--o{ DOCUMENTS : "submits"
    USERS ||--o{ DOCUMENT_REVIEWS : "reviews"
    USERS ||--o{ BOOKMARKS : "saves"
    USERS ||--o{ NOTIFICATIONS : "receives"
    USERS ||--o{ ACTIVITY_LOGS : "performs"
    
    DOCUMENTS ||--o{ DOCUMENT_KEYWORDS : "tagged with"
    DOCUMENTS ||--o{ DOCUMENT_STATISTICS : "tracks"
    DOCUMENTS ||--o{ DOCUMENT_REVIEWS : "reviewed by"
    DOCUMENTS ||--o{ BOOKMARKS : "bookmarked"
    
    KEYWORDS ||--o{ DOCUMENT_KEYWORDS : "used in"
    
    ACADEMIC_YEARS ||--o{ DOCUMENTS : "published in"

    FACULTIES {
        text id PK
        text name_ar
        text name_en
        text icon
        text color
        int doc_count
    }

    SPECIALIZATIONS {
        text id PK
        text name_ar
        text name_en
        text faculty_id FK
        int doc_count
    }

    USERS {
        text id PK
        text full_name
        text email UK
        text password_hash
        text role
        text faculty_id FK
        text specialization_id FK
    }

    DOCUMENTS {
        text id PK
        text title
        text abstract
        text author
        text supervisor
        text faculty_id FK
        text specialization_id FK
        text level
        text doc_type
        text year
        int downloads
        int views
        text status
    }

    KEYWORDS {
        text id PK
        text keyword_ar
        text keyword_en
        int usage_count
    }

    DOCUMENT_KEYWORDS {
        text id PK
        text document_id FK
        text keyword_id FK
        real relevance
    }

    DOCUMENT_STATISTICS {
        text id PK
        text document_id FK
        date stat_date
        int views_count
        int downloads_count
    }

    DOCUMENT_REVIEWS {
        text id PK
        text document_id FK
        text reviewer_id FK
        text status
        text comments
        int rating
    }

    BOOKMARKS {
        text id PK
        text user_id FK
        text document_id FK
        text notes
        text folder
    }

    NOTIFICATIONS {
        text id PK
        text user_id FK
        text title
        text message
        text type
        bool is_read
    }

    ACTIVITY_LOGS {
        text id PK
        text user_id FK
        text action
        text entity_type
        text entity_id
    }

    ACADEMIC_YEARS {
        text id PK
        text year_label UK
        bool is_current
    }

    SETTINGS {
        text id PK
        text site_name_ar
        text university_ar
        bool maintenance_mode
    }
```
*/

-- ============================================================================
-- ملخص العلاقات
-- ============================================================================
--
-- ┌─────────────────────────────────────────────────────────────────────┐
-- │                    مخطط العلاقات (ER Diagram)                       │
-- │              المستودع الرقمي الجامعي الذكي                          │
-- ├─────────────────────────────────────────────────────────────────────┤
-- │                                                                     │
-- │  ┌──────────────┐    1:N    ┌──────────────────┐                   │
-- │  │  SETTINGS    │           │  ACADEMIC_YEARS  │                   │
-- │  │  (إعدادات)   │           │  (سنوات جامعية)   │                   │
-- │  └──────────────┘           └────────┬─────────┘                   │
-- │                                      │ 1:N                         │
-- │  ┌──────────────┐                    │                             │
-- │  │  FACULTIES   │ ◄─────────────┐    │                             │
-- │  │  (كليات)     │               │    │                             │
-- │  └──┬───┬───┬───┘               │    │                             │
-- │     │   │   │                   │    │                             │
-- │  1:N│ 1:N│ 1:N│                 │    │                             │
-- │     │   │   │                   │    │                             │
-- │     │   │   ▼                   │    │                             │
-- │     │   │  ┌────────────────┐   │    │                             │
-- │     │   │  │  USERS         │   │    │                             │
-- │     │   │  │  (مستخدمون)     │   │    │                             │
-- │     │   │  └──┬──┬──┬──┬────┘   │    │                             │
-- │     │   │     │  │  │  │        │    │                             │
-- │     │   │  1:N│1:N│1:N│ 1:N│    │    │                             │
-- │     │   │     │  │  │  │        │    │                             │
-- │     │   │     │  │  │  ▼        │    │                             │
-- │     │   │     │  │  │ ┌──────────────┐                             │
-- │     │   │     │  │  │ │ACTIVITY_LOGS │                             │
-- │     │   │     │  │  │ │(سجل نشاطات)  │                             │
-- │     │   │     │  │  │ └──────────────┘                             │
-- │     │   │     │  │  │                                              │
-- │     │   │     │  │  ▼                                              │
-- │     │   │     │  │ ┌──────────────────┐                            │
-- │     │   │     │  │ │  NOTIFICATIONS   │                            │
-- │     │   │     │  │ │  (إشعارات)       │                            │
-- │     │   │     │  │ └──────────────────┘                            │
-- │     │   │     │  │                                                 │
-- │     │   │     │  ▼                                                 │
-- │     │   │     │ ┌──────────────────┐                               │
-- │     │   │     │ │  BOOKMARKS       │                               │
-- │     │   │     │ │  (مفضلات)        │ ◄──────┐                      │
-- │     │   │     │ └──────────────────┘        │                      │
-- │     │   │     │                             │                      │
-- │     │   │     ▼                             │                      │
-- │     │   │  ┌──────────────────┐             │                      │
-- │     │   │  │ DOCUMENT_REVIEWS │             │                      │
-- │     │   │  │ (مراجعات)        │ ◄──────┐    │                      │
-- │     │   │  └──────────────────┘        │    │                      │
-- │     │   │                              │    │                      │
-- │     │   ▼                              │    │                      │
-- │     │  ┌──────────────────┐            │    │                      │
-- │     │  │  SPECIALIZATIONS │            │    │                      │
-- │     │  │  (تخصصات)        │            │    │                      │
-- │     │  └──────┬───────────┘            │    │                      │
-- │     │         │ 1:N                    │    │                      │
-- │     │         │                        │    │                      │
-- │     ▼         ▼                        │    │                      │
-- │  ┌──────────────────────────────┐      │    │                      │
-- │  │        DOCUMENTS             │──────┴────┘                      │
-- │  │        (وثائق)               │                                  │
-- │  └──┬──────────┬────────────────┘                                  │
-- │     │          │                                                   │
-- │  1:N│       1:N│                                                   │
-- │     │          │                                                   │
-- │     ▼          ▼                                                   │
-- │  ┌────────────────────┐  ┌────────────────────────┐               │
-- │  │ DOCUMENT_KEYWORDS  │  │ DOCUMENT_STATISTICS    │               │
-- │  │ (كلمات مفتاحية)    │  │ (إحصائيات يومية)       │               │
-- │  └────────┬───────────┘  └────────────────────────┘               │
-- │           │ N:1                                                    │
-- │           ▼                                                        │
-- │  ┌──────────────────┐                                              │
-- │  │    KEYWORDS      │                                              │
-- │  │  (كلمات مفتاحية) │                                              │
-- │  └──────────────────┘                                              │
-- │                                                                     │
-- └─────────────────────────────────────────────────────────────────────┘
--
-- ============================================================================
-- ملخص الجداول: 12 جدول
-- ============================================================================
-- 1.  settings              - إعدادات المنصة (1 سجل)
-- 2.  academic_years        - السنوات الجامعية
-- 3.  faculties             - الكليات (10)
-- 4.  specializations       - التخصصات (40)
-- 5.  users                 - المستخدمون
-- 6.  documents             - الوثائق الأكاديمية
-- 7.  keywords              - الكلمات المفتاحية
-- 8.  document_keywords     - ربط الوثائق بالكلمات (Many-to-Many)
-- 9.  document_statistics   - إحصائيات يومية للوثائق
-- 10. document_reviews      - مراجعات الوثائق
-- 11. bookmarks             - مفضلات المستخدمين
-- 12. notifications         - إشعارات المستخدمين
-- 13. activity_logs         - سجل النشاطات
-- ============================================================================
