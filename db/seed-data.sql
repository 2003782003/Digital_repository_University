-- ============================================================================
-- المستودع الرقمي الجامعي الذكي - بيانات البذور (Seed Data)
-- جامعة الشهيد حمه لخضر - الوادي
-- ============================================================================
-- الإصدار: 1.0
-- التاريخ: 2026-03-18
-- يتم تنفيذ هذا الملف بعد database.sql
-- ============================================================================

-- ============================================================================
-- 1. إعدادات المنصة
-- ============================================================================

INSERT INTO settings (id, site_name_ar, site_name_en, university_ar, university_en, contact_email, contact_phone)
VALUES (
    'config-001',
    'المستودع الرقمي الجامعي الذكي',
    'Smart University Digital Repository',
    'جامعة الشهيد حمه لخضر - الوادي',
    'University of Hamma Lakhdar - El Oued',
    'repository@univ-eloued.dz',
    '+213 32 22 41 62'
);

-- ============================================================================
-- 2. السنوات الجامعية
-- ============================================================================

INSERT INTO academic_years (id, year_label, start_date, end_date, is_current) VALUES
('ay-2025', '2024/2025', '2024-09-15', '2025-07-15', TRUE),
('ay-2024', '2023/2024', '2023-09-15', '2024-07-15', FALSE),
('ay-2023', '2022/2023', '2022-09-15', '2023-07-15', FALSE),
('ay-2022', '2021/2022', '2021-09-15', '2022-07-15', FALSE),
('ay-2021', '2020/2021', '2020-09-15', '2021-07-15', FALSE);

-- ============================================================================
-- 3. الكليات (10 كليات)
-- ============================================================================

INSERT INTO faculties (id, name_ar, name_en, name_fr, icon, color, description, doc_count, sort_order) VALUES
('fac-tech', 'كلية التكنولوجيا', 'Faculty of Technology', 'Faculté de Technologie', 'fa-microchip', '#2E7D6F', 'تضم أقسام الهندسة الميكانيكية والكهربائية والمدنية والطرائق والبتروكيمياء', 245, 1),
('fac-sci', 'كلية العلوم الدقيقة', 'Faculty of Exact Sciences', 'Faculté des Sciences Exactes', 'fa-atom', '#1B5E4F', 'تشمل الرياضيات والفيزياء والكيمياء وعلوم المادة والإعلام الآلي', 312, 2),
('fac-nat', 'كلية العلوم الطبيعية و الحياة', 'Faculty of Natural & Life Sciences', 'Faculté des Sciences de la Nature et de la Vie', 'fa-leaf', '#4CAF50', 'تضم علوم الطبيعة والحياة والفلاحة والبيولوجيا', 198, 3),
('fac-soc', 'كلية العلوم الاجتماعية و الإنسانية', 'Faculty of Social & Human Sciences', 'Faculté des Sciences Sociales et Humaines', 'fa-users', '#B8860B', 'تشمل علم النفس والتاريخ والإعلام والاتصال وعلوم التربية', 276, 4),
('fac-eco', 'كلية العلوم الاقتصادية و التجارية و التسيير', 'Faculty of Economics, Commerce & Management', 'Faculté des Sciences Économiques, Commerciales et de Gestion', 'fa-chart-line', '#D4A843', 'تضم العلوم الاقتصادية والتجارية والمالية والمحاسبية وعلوم التسيير', 334, 5),
('fac-isl', 'كلية العلوم الإسلامية و الشريعة', 'Faculty of Islamic Sciences & Sharia', 'Faculté des Sciences Islamiques et de la Charia', 'fa-mosque', '#2E7D6F', 'تشمل أصول الدين والحضارة الإسلامية والشريعة', 187, 6),
('fac-lit', 'كلية الآداب و اللغات', 'Faculty of Letters & Languages', 'Faculté des Lettres et des Langues', 'fa-book-open', '#8B6914', 'تضم اللغة العربية والفرنسية والإنجليزية والترجمة', 289, 7),
('fac-law', 'كلية الحقوق و العلوم السياسية', 'Faculty of Law & Political Sciences', 'Faculté de Droit et des Sciences Politiques', 'fa-balance-scale', '#1B5E4F', 'تشمل القانون العام والخاص والعلوم السياسية', 256, 8),
('fac-med', 'كلية الطب', 'Faculty of Medicine', 'Faculté de Médecine', 'fa-stethoscope', '#C0392B', 'تضم مختلف التخصصات الطبية والصحية', 145, 9),
('fac-eng', 'كلية الهندسة', 'Faculty of Engineering', 'Faculté d''Ingénierie', 'fa-drafting-compass', '#34495E', 'تضم التخصصات الهندسية المتقدمة والتطبيقية', 167, 10);

-- ============================================================================
-- 4. التخصصات (40 تخصص)
-- ============================================================================

-- كلية التكنولوجيا (5 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-mech', 'هندسة ميكانيكية', 'Mechanical Engineering', 'Génie Mécanique', 'fac-tech', 'MECH', 56, 1),
('sp-elec', 'هندسة كهربائية', 'Electrical Engineering', 'Génie Électrique', 'fac-tech', 'ELEC', 48, 2),
('sp-petro', 'هندسة الطرائق و البتروكيمياء', 'Process & Petrochemical Engineering', 'Génie des Procédés et Pétrochimie', 'fac-tech', 'PETRO', 42, 3),
('sp-civil', 'الهندسة المدنية و الري', 'Civil & Irrigation Engineering', 'Génie Civil et Hydraulique', 'fac-tech', 'CIVIL', 55, 4),
('sp-techcom', 'جذع مشترك تكنولوجيا', 'Common Core Technology', 'Tronc Commun Technologie', 'fac-tech', 'TCOM', 44, 5);

-- كلية العلوم الدقيقة (5 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-math', 'رياضيات', 'Mathematics', 'Mathématiques', 'fac-sci', 'MATH', 67, 1),
('sp-phys', 'فيزياء', 'Physics', 'Physique', 'fac-sci', 'PHYS', 72, 2),
('sp-matter', 'علوم المادة', 'Material Sciences', 'Sciences de la Matière', 'fac-sci', 'MATT', 58, 3),
('sp-cs', 'إعلام آلي', 'Computer Science', 'Informatique', 'fac-sci', 'CS', 63, 4),
('sp-chem', 'كيمياء', 'Chemistry', 'Chimie', 'fac-sci', 'CHEM', 52, 5);

-- كلية العلوم الطبيعية و الحياة (3 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-natlife', 'علوم الطبيعة و الحياة', 'Natural & Life Sciences', 'Sciences de la Nature et de la Vie', 'fac-nat', 'NATLF', 68, 1),
('sp-agri', 'قسم الفلاحة', 'Agriculture Department', 'Département d''Agriculture', 'fac-nat', 'AGRI', 62, 2),
('sp-bio', 'قسم البيولوجيا', 'Biology Department', 'Département de Biologie', 'fac-nat', 'BIO', 68, 3);

-- كلية العلوم الاجتماعية و الإنسانية (6 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-media', 'الإعلام و الاتصال', 'Media & Communication', 'Médias et Communication', 'fac-soc', 'MEDIA', 45, 1),
('sp-hist', 'التاريخ', 'History', 'Histoire', 'fac-soc', 'HIST', 48, 2),
('sp-psych', 'علم النفس', 'Psychology', 'Psychologie', 'fac-soc', 'PSYCH', 52, 3),
('sp-psychedu', 'علم النفس و علوم التربية', 'Psychology & Education Sciences', 'Psychologie et Sciences de l''Éducation', 'fac-soc', 'PEDU', 43, 4),
('sp-socsci', 'علوم اجتماعية', 'Social Sciences', 'Sciences Sociales', 'fac-soc', 'SOCSCI', 47, 5),
('sp-humsci', 'علوم إنسانية', 'Human Sciences', 'Sciences Humaines', 'fac-soc', 'HUMSCI', 41, 6);

-- كلية العلوم الاقتصادية و التجارية و التسيير (5 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-econ', 'العلوم الاقتصادية', 'Economics', 'Sciences Économiques', 'fac-eco', 'ECON', 72, 1),
('sp-econcom', 'العلوم الاقتصادية و التجارية و علوم التسيير', 'Economics, Commerce & Management Sciences', 'Sciences Économiques, Commerciales et de Gestion', 'fac-eco', 'ECMG', 65, 2),
('sp-comsci', 'العلوم التجارية', 'Commercial Sciences', 'Sciences Commerciales', 'fac-eco', 'COMSCI', 58, 3),
('sp-finacc', 'العلوم المالية و المحاسبية', 'Financial & Accounting Sciences', 'Sciences Financières et Comptables', 'fac-eco', 'FINACC', 71, 4),
('sp-mgmt', 'علوم التسيير', 'Management Sciences', 'Sciences de Gestion', 'fac-eco', 'MGMT', 68, 5);

-- كلية العلوم الإسلامية و الشريعة (4 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-islcom', 'جذع مشترك علوم إسلامية', 'Common Core Islamic Sciences', 'Tronc Commun Sciences Islamiques', 'fac-isl', 'ISLCOM', 38, 1),
('sp-relfound', 'قسم أصول الدين', 'Foundations of Religion', 'Fondements de la Religion', 'fac-isl', 'RELFD', 52, 2),
('sp-islciv', 'قسم الحضارة الإسلامية', 'Islamic Civilization', 'Civilisation Islamique', 'fac-isl', 'ISLCV', 48, 3),
('sp-sharia', 'قسم الشريعة', 'Sharia Department', 'Département de la Charia', 'fac-isl', 'SHARIA', 49, 4);

-- كلية الآداب و اللغات (4 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-arabic', 'اللغة و الأدب العربي', 'Arabic Language & Literature', 'Langue et Littérature Arabe', 'fac-lit', 'ARAB', 78, 1),
('sp-french', 'اللغة و الأدب الفرنسي', 'French Language & Literature', 'Langue et Littérature Française', 'fac-lit', 'FREN', 65, 2),
('sp-english', 'اللغة و الأدب الإنجليزي', 'English Language & Literature', 'Langue et Littérature Anglaise', 'fac-lit', 'ENG', 72, 3),
('sp-trans', 'قسم الترجمة', 'Translation Department', 'Département de Traduction', 'fac-lit', 'TRANS', 74, 4);

-- كلية الحقوق و العلوم السياسية (3 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-polsci', 'قسم العلوم السياسية', 'Political Sciences', 'Sciences Politiques', 'fac-law', 'POLSCI', 82, 1),
('sp-publaw', 'قسم القانون العام', 'Public Law', 'Droit Public', 'fac-law', 'PUBLAW', 88, 2),
('sp-privlaw', 'قسم القانون الخاص', 'Private Law', 'Droit Privé', 'fac-law', 'PRIVLAW', 86, 3);

-- كلية الطب (2 تخصص)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-genmed', 'الطب العام', 'General Medicine', 'Médecine Générale', 'fac-med', 'GMED', 78, 1),
('sp-pharm', 'الصيدلة', 'Pharmacy', 'Pharmacie', 'fac-med', 'PHARM', 67, 2);

-- كلية الهندسة (3 تخصصات)
INSERT INTO specializations (id, name_ar, name_en, name_fr, faculty_id, code, doc_count, sort_order) VALUES
('sp-archeng', 'الهندسة المعمارية', 'Architecture', 'Architecture', 'fac-eng', 'ARCH', 56, 1),
('sp-indeng', 'الهندسة الصناعية', 'Industrial Engineering', 'Génie Industriel', 'fac-eng', 'INDENG', 55, 2),
('sp-autoeng', 'الأتمتة و التحكم', 'Automation & Control', 'Automatique et Contrôle', 'fac-eng', 'AUTO', 56, 3);

-- ============================================================================
-- 5. المستخدمون (حسابات تجريبية)
-- ============================================================================

-- ملاحظة: كلمات المرور هنا لأغراض التجربة فقط
-- في بيئة الإنتاج يجب استخدام bcrypt/argon2 للتشفير

INSERT INTO users (id, full_name, email, password_hash, role, faculty_id, specialization_id, is_active, is_verified, bio) VALUES

-- المديرون
('user-001', 'المدير العام', 'admin@univ-eloued.dz', '$2b$12$admin123hashed', 'admin', NULL, NULL, TRUE, TRUE,
 'مدير المستودع الرقمي الجامعي الذكي'),

('user-002', 'أ.د. عبد الرحمن بوزيد', 'admin2@univ-eloued.dz', '$2b$12$admin456hashed', 'admin', 'fac-sci', NULL, TRUE, TRUE,
 'نائب المدير المكلف بالبحث العلمي'),

-- المشرفون
('user-003', 'د. أحمد بوزيد', 'supervisor@univ-eloued.dz', '$2b$12$super123hashed', 'supervisor', 'fac-tech', 'sp-mech', TRUE, TRUE,
 'أستاذ محاضر بقسم الهندسة الميكانيكية'),

('user-004', 'د. سمير حمادي', 'samir.hamadi@univ-eloued.dz', '$2b$12$super456hashed', 'supervisor', 'fac-sci', 'sp-cs', TRUE, TRUE,
 'أستاذ محاضر بقسم الإعلام الآلي - مختص في الذكاء الاصطناعي'),

('user-005', 'أ.د. نورالدين شيخي', 'noureddine.cheikhi@univ-eloued.dz', '$2b$12$super789hashed', 'supervisor', 'fac-eco', 'sp-econ', TRUE, TRUE,
 'أستاذ التعليم العالي بقسم العلوم الاقتصادية'),

('user-006', 'د. إبراهيم بوخلوة', 'ibrahim.boukheloua@univ-eloued.dz', '$2b$12$super101hashed', 'supervisor', 'fac-law', 'sp-publaw', TRUE, TRUE,
 'أستاذ محاضر بقسم القانون العام'),

('user-007', 'د. مصطفى قويدر', 'mustapha.gouider@univ-eloued.dz', '$2b$12$super102hashed', 'supervisor', 'fac-nat', 'sp-bio', TRUE, TRUE,
 'أستاذ محاضر بقسم البيولوجيا'),

('user-008', 'د. عمار بوعكاز', 'ammar.bouakkaz@univ-eloued.dz', '$2b$12$super103hashed', 'supervisor', 'fac-lit', 'sp-trans', TRUE, TRUE,
 'أستاذ محاضر بقسم الترجمة'),

('user-009', 'أ.د. عبد القادر زرقة', 'abdelkader.zergua@univ-eloued.dz', '$2b$12$super104hashed', 'supervisor', 'fac-isl', 'sp-sharia', TRUE, TRUE,
 'أستاذ التعليم العالي بقسم الشريعة'),

('user-010', 'د. عبد الرحمن مساعد', 'abderrahman.messaad@univ-eloued.dz', '$2b$12$super105hashed', 'supervisor', 'fac-tech', 'sp-elec', TRUE, TRUE,
 'أستاذ محاضر بقسم الهندسة الكهربائية'),

('user-011', 'أ.د. خالد لعريبي', 'khaled.laribi@univ-eloued.dz', '$2b$12$super106hashed', 'supervisor', 'fac-sci', 'sp-phys', TRUE, TRUE,
 'أستاذ التعليم العالي بقسم الفيزياء'),

('user-012', 'د. رشيد بن ناصر', 'rachid.bennaceur@univ-eloued.dz', '$2b$12$super107hashed', 'supervisor', 'fac-soc', 'sp-psych', TRUE, TRUE,
 'أستاذ محاضر بقسم علم النفس'),

('user-013', 'أ.د. محمد العربي شعبان', 'mohamad.chaabane@univ-eloued.dz', '$2b$12$super108hashed', 'supervisor', 'fac-tech', 'sp-elec', TRUE, TRUE,
 'أستاذ التعليم العالي - مختص في الطاقات المتجددة'),

('user-014', 'د. عيسى بن عودة', 'aissa.benouda@univ-eloued.dz', '$2b$12$super109hashed', 'supervisor', 'fac-eco', 'sp-finacc', TRUE, TRUE,
 'أستاذ محاضر بقسم العلوم المالية والمحاسبية'),

-- الطلاب
('user-020', 'محمد بن علي', 'student@univ-eloued.dz', '$2b$12$student123hashed', 'student', 'fac-tech', 'sp-mech', TRUE, TRUE,
 'طالب ماستر - هندسة ميكانيكية'),

('user-021', 'فاطمة الزهراء شريف', 'fatima.cherif@univ-eloued.dz', '$2b$12$student456hashed', 'student', 'fac-tech', 'sp-elec', TRUE, TRUE,
 'طالبة ماستر - هندسة كهربائية'),

('user-022', 'يوسف بن عمر', 'youssef.benomar@univ-eloued.dz', '$2b$12$student789hashed', 'student', 'fac-sci', 'sp-phys', TRUE, TRUE,
 'طالب دكتوراه - فيزياء نظرية'),

('user-023', 'أمينة بلقاسم', 'amina.belkacem@univ-eloued.dz', '$2b$12$student101hashed', 'student', 'fac-sci', 'sp-cs', TRUE, TRUE,
 'طالبة ماستر - إعلام آلي'),

('user-024', 'عبد الله مقران', 'abdellah.mokrane@univ-eloued.dz', '$2b$12$student102hashed', 'student', 'fac-eco', 'sp-econ', TRUE, TRUE,
 'طالب دكتوراه - علوم اقتصادية'),

('user-025', 'سارة بن خليف', 'sara.benkhelif@univ-eloued.dz', '$2b$12$student103hashed', 'student', 'fac-law', 'sp-publaw', TRUE, TRUE,
 'طالبة ماستر - قانون عام'),

('user-026', 'نور الهدى بلعباس', 'nour.belabbes@univ-eloued.dz', '$2b$12$student104hashed', 'student', 'fac-nat', 'sp-bio', TRUE, TRUE,
 'طالبة ماستر - بيولوجيا'),

('user-027', 'ليلى حسيني', 'leila.hassini@univ-eloued.dz', '$2b$12$student105hashed', 'student', 'fac-lit', 'sp-trans', TRUE, TRUE,
 'طالبة ماستر - ترجمة'),

('user-028', 'إبراهيم بن صالح', 'ibrahim.bensaleh@univ-eloued.dz', '$2b$12$student106hashed', 'student', 'fac-isl', 'sp-sharia', TRUE, TRUE,
 'طالب دكتوراه - فقه إسلامي'),

('user-029', 'خديجة بوعلام', 'khadija.boualem@univ-eloued.dz', '$2b$12$student107hashed', 'student', 'fac-soc', 'sp-psych', TRUE, TRUE,
 'طالبة ماستر - علم النفس'),

('user-030', 'كريم بوزيان', 'karim.bouziane@univ-eloued.dz', '$2b$12$student108hashed', 'student', 'fac-tech', 'sp-elec', TRUE, TRUE,
 'طالب دكتوراه - هندسة كهربائية'),

('user-031', 'رضا ملياني', 'reda.meliani@univ-eloued.dz', '$2b$12$student109hashed', 'student', 'fac-eco', 'sp-finacc', TRUE, TRUE,
 'طالب ماستر - علوم مالية ومحاسبية');

-- ============================================================================
-- 6. الكلمات المفتاحية
-- ============================================================================

INSERT INTO keywords (id, keyword_ar, keyword_en, usage_count) VALUES
('kw-001', 'فولاذ مقاوم للصدأ', 'stainless steel', 3),
('kw-002', 'خواص ميكانيكية', 'mechanical properties', 5),
('kw-003', 'درجة حرارة', 'temperature', 4),
('kw-004', 'اختبار شد', 'tensile test', 2),
('kw-005', 'إنترنت الأشياء', 'Internet of Things', 8),
('kw-006', 'نظام مراقبة', 'monitoring system', 3),
('kw-007', 'Arduino', 'Arduino', 6),
('kw-008', 'Raspberry Pi', 'Raspberry Pi', 4),
('kw-009', 'معادلة شرودينغر', 'Schrödinger equation', 2),
('kw-010', 'تحليل عددي', 'numerical analysis', 7),
('kw-011', 'فيزياء نظرية', 'theoretical physics', 3),
('kw-012', 'ميكانيكا كمية', 'quantum mechanics', 4),
('kw-013', 'تعلم عميق', 'deep learning', 15),
('kw-014', 'تصنيف صور', 'image classification', 8),
('kw-015', 'شبكة عصبية', 'neural network', 12),
('kw-016', 'تشخيص طبي', 'medical diagnosis', 6),
('kw-017', 'سياسة نقدية', 'monetary policy', 4),
('kw-018', 'نمو اقتصادي', 'economic growth', 9),
('kw-019', 'الجزائر', 'Algeria', 25),
('kw-020', 'سلاسل زمنية', 'time series', 7),
('kw-021', 'حماية البيئة', 'environmental protection', 5),
('kw-022', 'قانون بيئي', 'environmental law', 3),
('kw-023', 'تشريع جزائري', 'Algerian legislation', 8),
('kw-024', 'جزاءات', 'sanctions', 2),
('kw-025', 'تنوع بيولوجي', 'biodiversity', 6),
('kw-026', 'واحات', 'oases', 3),
('kw-027', 'وادي سوف', 'El Oued', 12),
('kw-028', 'بيئة', 'environment', 14),
('kw-029', 'ترجمة أدبية', 'literary translation', 4),
('kw-030', 'ألبير كامو', 'Albert Camus', 2),
('kw-031', 'الغريب', 'The Stranger', 1),
('kw-032', 'ترجمة فرنسية عربية', 'French-Arabic translation', 3),
('kw-033', 'وقف', 'waqf', 5),
('kw-034', 'فقه إسلامي', 'Islamic jurisprudence', 8),
('kw-035', 'مذاهب فقهية', 'jurisprudential schools', 3),
('kw-036', 'تنمية', 'development', 11),
('kw-037', 'وسائل تواصل اجتماعي', 'social media', 18),
('kw-038', 'تحصيل دراسي', 'academic achievement', 7),
('kw-039', 'طلبة جامعة', 'university students', 12),
('kw-040', 'منهج وصفي', 'descriptive methodology', 6),
('kw-041', 'طاقة شمسية', 'solar energy', 9),
('kw-042', 'خلايا كهروضوئية', 'photovoltaic cells', 5),
('kw-043', 'مناخ صحراوي', 'Saharan climate', 4),
('kw-044', 'تحسين', 'optimization', 13),
('kw-045', 'محاسبة إبداعية', 'creative accounting', 3),
('kw-046', 'معلومات مالية', 'financial information', 6),
('kw-047', 'قوائم مالية', 'financial statements', 5),
('kw-048', 'بورصة', 'stock exchange', 4),
('kw-049', 'ذكاء اصطناعي', 'artificial intelligence', 20),
('kw-050', 'معالجة لغة طبيعية', 'natural language processing', 8);

-- ============================================================================
-- 7. الوثائق الأكاديمية (12 وثيقة تجريبية)
-- ============================================================================

INSERT INTO documents (id, title, abstract, author, supervisor, faculty_id, specialization_id, level, doc_type, year, academic_year_id, language, pages, downloads, views, status, submitted_by, university, published_at) VALUES

('doc-001',
 'تأثير درجة الحرارة على الخواص الميكانيكية للفولاذ المقاوم للصدأ',
 'تهدف هذه الدراسة إلى تحليل تأثير درجات الحرارة المرتفعة على الخواص الميكانيكية للفولاذ المقاوم للصدأ من النوع 304L. تم إجراء اختبارات الشد والصلابة عند درجات حرارة مختلفة تتراوح بين 25 و800 درجة مئوية. أظهرت النتائج انخفاضاً ملحوظاً في مقاومة الشد ومعامل المرونة مع ارتفاع درجة الحرارة، مع تغير واضح في البنية المجهرية للمادة. تم مقارنة النتائج التجريبية مع النماذج الرياضية المتاحة في الأدبيات العلمية.',
 'محمد بن علي', 'د. أحمد بوزيد', 'fac-tech', 'sp-mech', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 120, 234, 567, 'منشور', 'user-020',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-06-15 10:00:00'),

('doc-002',
 'تصميم وتنفيذ نظام مراقبة ذكي باستخدام إنترنت الأشياء',
 'يقدم هذا البحث تصميم وتنفيذ نظام مراقبة ذكي يعتمد على تقنيات إنترنت الأشياء (IoT) لمراقبة البيئة المحيطة في المنشآت الصناعية. يستخدم النظام حساسات متعددة متصلة بمتحكم Arduino ولوحة Raspberry Pi لجمع البيانات البيئية مثل درجة الحرارة والرطوبة وجودة الهواء. تم تطوير واجهة ويب تفاعلية لعرض البيانات في الوقت الحقيقي مع نظام تنبيه آلي.',
 'فاطمة الزهراء شريف', 'د. عبد الرحمن مساعد', 'fac-tech', 'sp-elec', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 98, 189, 423, 'منشور', 'user-021',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-06-20 14:30:00'),

('doc-003',
 'دراسة تحليلية لمعادلات شرودينغر غير الخطية',
 'تتناول هذه الأطروحة دراسة تحليلية معمقة لمعادلات شرودينغر غير الخطية باستخدام طرق التحليل العددي والرياضي. تم التركيز على إيجاد حلول تحليلية دقيقة لمعادلة شرودينغر غير الخطية مع جهد تربيعي. كما تم تطوير خوارزمية عددية جديدة لحل المعادلة في الأبعاد الثلاثة مع دراسة استقرار الحلول وتقاربها.',
 'يوسف بن عمر', 'أ.د. خالد لعريبي', 'fac-sci', 'sp-phys', 'دكتوراه', 'أطروحة',
 '2023/2024', 'ay-2024', 'العربية', 245, 312, 789, 'منشور', 'user-022',
 'جامعة الشهيد حمه لخضر - الوادي', '2024-10-05 09:00:00'),

('doc-004',
 'خوارزميات التعلم العميق لتصنيف الصور الطبية',
 'يقدم هذا البحث نظاماً متقدماً لتصنيف الصور الطبية باستخدام خوارزميات التعلم العميق. تم تطوير نموذج شبكة عصبية تلافيفية (CNN) محسّن لتشخيص أمراض الرئة من صور الأشعة السينية بدقة تصل إلى 97.5%. تم استخدام تقنيات نقل التعلم (Transfer Learning) من شبكة ResNet50 مع تقنية توسيع البيانات لتحسين أداء النموذج.',
 'أمينة بلقاسم', 'د. سمير حمادي', 'fac-sci', 'sp-cs', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'الفرنسية', 135, 456, 1023, 'منشور', 'user-023',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-05-20 11:00:00'),

('doc-005',
 'أثر السياسة النقدية على النمو الاقتصادي في الجزائر',
 'تهدف هذه الدراسة إلى تحليل أثر السياسة النقدية على معدلات النمو الاقتصادي في الجزائر خلال الفترة 2000-2024. تم استخدام نماذج الانحدار المتعدد وتحليل السلاسل الزمنية (نموذج VAR) لدراسة العلاقة بين أدوات السياسة النقدية والمتغيرات الاقتصادية الكلية. أظهرت النتائج وجود علاقة طردية ضعيفة بين عرض النقود والنمو الاقتصادي.',
 'عبد الله مقران', 'أ.د. نورالدين شيخي', 'fac-eco', 'sp-econ', 'دكتوراه', 'أطروحة',
 '2023/2024', 'ay-2024', 'العربية', 278, 287, 654, 'منشور', 'user-024',
 'جامعة الشهيد حمه لخضر - الوادي', '2024-09-15 08:30:00'),

('doc-006',
 'الحماية القانونية للبيئة في التشريع الجزائري',
 'تتناول هذه المذكرة دراسة الإطار القانوني لحماية البيئة في التشريع الجزائري، مع التركيز على آليات الرقابة والجزاءات المترتبة على المخالفات البيئية. تم تحليل النصوص القانونية والتنظيمية المتعلقة بحماية البيئة وتقييم مدى فعاليتها في تحقيق التنمية المستدامة.',
 'سارة بن خليف', 'د. إبراهيم بوخلوة', 'fac-law', 'sp-publaw', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 112, 198, 445, 'منشور', 'user-025',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-07-01 10:00:00'),

('doc-007',
 'التنوع البيولوجي في واحات وادي سوف: دراسة ميدانية',
 'تقدم هذه الدراسة الميدانية مسحاً شاملاً للتنوع البيولوجي في واحات منطقة وادي سوف بالجنوب الشرقي الجزائري. تم حصر وتوثيق الأنواع النباتية والحيوانية المتواجدة في المنطقة مع تقييم حالة التنوع البيولوجي وتحديد التهديدات الرئيسية. تم اقتراح خطة عمل للمحافظة على التنوع البيولوجي في المنطقة.',
 'نور الهدى بلعباس', 'د. مصطفى قويدر', 'fac-nat', 'sp-bio', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 145, 167, 389, 'منشور', 'user-026',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-06-25 09:30:00'),

('doc-008',
 'الترجمة الأدبية بين الأمانة والتصرف: رواية الغريب لألبير كامو نموذجاً',
 'يتناول هذا البحث إشكالية الترجمة الأدبية من الفرنسية إلى العربية من خلال دراسة مقارنة لترجمات رواية "الغريب" لألبير كامو. تم تحليل استراتيجيات الترجمة المستخدمة من قبل ثلاثة مترجمين عرب مع التركيز على ثنائية الأمانة والتصرف في نقل الأسلوب الأدبي والمعنى الثقافي.',
 'ليلى حسيني', 'د. عمار بوعكاز', 'fac-lit', 'sp-trans', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 108, 145, 312, 'منشور', 'user-027',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-07-05 14:00:00'),

('doc-009',
 'أحكام الوقف في الفقه الإسلامي وتطبيقاته المعاصرة',
 'تتناول هذه الدراسة أحكام الوقف في الفقه الإسلامي من خلال استعراض آراء المذاهب الفقهية الأربعة، مع التركيز على تطبيقات الوقف المعاصرة ودوره في التنمية الاجتماعية والاقتصادية. تم تحليل النماذج الوقفية الناجحة في العالم الإسلامي واقتراح إطار مؤسسي لتفعيل دور الوقف في الجزائر.',
 'إبراهيم بن صالح', 'أ.د. عبد القادر زرقة', 'fac-isl', 'sp-sharia', 'دكتوراه', 'أطروحة',
 '2023/2024', 'ay-2024', 'العربية', 320, 234, 567, 'منشور', 'user-028',
 'جامعة الشهيد حمه لخضر - الوادي', '2024-11-20 09:00:00'),

('doc-010',
 'أثر وسائل التواصل الاجتماعي على التحصيل الدراسي لدى طلبة الجامعة',
 'تهدف هذه الدراسة إلى الكشف عن أثر استخدام وسائل التواصل الاجتماعي على التحصيل الدراسي لدى عينة من طلبة جامعة الوادي. تم استخدام المنهج الوصفي التحليلي مع استبانة شملت 350 طالباً وطالبة. أظهرت النتائج وجود علاقة سلبية بين الاستخدام المفرط لوسائل التواصل والتحصيل الدراسي.',
 'خديجة بوعلام', 'د. رشيد بن ناصر', 'fac-soc', 'sp-psych', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 95, 378, 890, 'منشور', 'user-029',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-06-10 11:30:00'),

('doc-011',
 'Optimization of Solar Panel Efficiency in Saharan Climate Conditions',
 'This research investigates the optimization of photovoltaic solar panel efficiency under the extreme climatic conditions of the Saharan region in southern Algeria. A comprehensive experimental study was conducted comparing different panel technologies including monocrystalline, polycrystalline, and thin-film panels. The effects of high temperature, dust accumulation, and solar radiation intensity on panel performance were analyzed. A novel cooling system was proposed that improved panel efficiency by 12.3%.',
 'كريم بوزيان', 'أ.د. محمد العربي شعبان', 'fac-tech', 'sp-elec', 'دكتوراه', 'مقال علمي',
 '2024/2025', 'ay-2025', 'الإنجليزية', 18, 523, 1245, 'منشور', 'user-030',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-03-10 08:00:00'),

('doc-012',
 'المحاسبة الإبداعية وأثرها على جودة المعلومات المالية',
 'تسعى هذه الدراسة لتحليل ممارسات المحاسبة الإبداعية وتأثيرها على جودة وموثوقية المعلومات المالية المقدمة في القوائم المالية للشركات الجزائرية المدرجة في بورصة الجزائر. تم استخدام نموذج جونز المعدّل (Modified Jones Model) لقياس إدارة الأرباح مع تحليل عينة من 45 شركة خلال الفترة 2018-2024.',
 'رضا ملياني', 'د. عيسى بن عودة', 'fac-eco', 'sp-finacc', 'ماستر', 'مذكرة',
 '2024/2025', 'ay-2025', 'العربية', 118, 267, 534, 'منشور', 'user-031',
 'جامعة الشهيد حمه لخضر - الوادي', '2025-07-10 10:00:00');

-- ============================================================================
-- 8. ربط الوثائق بالكلمات المفتاحية
-- ============================================================================

-- doc-001: فولاذ مقاوم للصدأ
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-001', 'doc-001', 'kw-001'),
('dk-002', 'doc-001', 'kw-002'),
('dk-003', 'doc-001', 'kw-003'),
('dk-004', 'doc-001', 'kw-004');

-- doc-002: نظام مراقبة IoT
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-005', 'doc-002', 'kw-005'),
('dk-006', 'doc-002', 'kw-006'),
('dk-007', 'doc-002', 'kw-007'),
('dk-008', 'doc-002', 'kw-008');

-- doc-003: معادلات شرودينغر
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-009', 'doc-003', 'kw-009'),
('dk-010', 'doc-003', 'kw-010'),
('dk-011', 'doc-003', 'kw-011'),
('dk-012', 'doc-003', 'kw-012');

-- doc-004: تعلم عميق
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-013', 'doc-004', 'kw-013'),
('dk-014', 'doc-004', 'kw-014'),
('dk-015', 'doc-004', 'kw-015'),
('dk-016', 'doc-004', 'kw-016');

-- doc-005: سياسة نقدية
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-017', 'doc-005', 'kw-017'),
('dk-018', 'doc-005', 'kw-018'),
('dk-019', 'doc-005', 'kw-019'),
('dk-020', 'doc-005', 'kw-020');

-- doc-006: حماية البيئة
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-021', 'doc-006', 'kw-021'),
('dk-022', 'doc-006', 'kw-022'),
('dk-023', 'doc-006', 'kw-023'),
('dk-024', 'doc-006', 'kw-024');

-- doc-007: تنوع بيولوجي
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-025', 'doc-007', 'kw-025'),
('dk-026', 'doc-007', 'kw-026'),
('dk-027', 'doc-007', 'kw-027'),
('dk-028', 'doc-007', 'kw-028');

-- doc-008: ترجمة أدبية
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-029', 'doc-008', 'kw-029'),
('dk-030', 'doc-008', 'kw-030'),
('dk-031', 'doc-008', 'kw-031'),
('dk-032', 'doc-008', 'kw-032');

-- doc-009: وقف إسلامي
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-033', 'doc-009', 'kw-033'),
('dk-034', 'doc-009', 'kw-034'),
('dk-035', 'doc-009', 'kw-035'),
('dk-036', 'doc-009', 'kw-036');

-- doc-010: وسائل تواصل
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-037', 'doc-010', 'kw-037'),
('dk-038', 'doc-010', 'kw-038'),
('dk-039', 'doc-010', 'kw-039'),
('dk-040', 'doc-010', 'kw-040');

-- doc-011: طاقة شمسية
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-041', 'doc-011', 'kw-041'),
('dk-042', 'doc-011', 'kw-042'),
('dk-043', 'doc-011', 'kw-043'),
('dk-044', 'doc-011', 'kw-044');

-- doc-012: محاسبة إبداعية
INSERT INTO document_keywords (id, document_id, keyword_id) VALUES
('dk-045', 'doc-012', 'kw-045'),
('dk-046', 'doc-012', 'kw-046'),
('dk-047', 'doc-012', 'kw-047'),
('dk-048', 'doc-012', 'kw-048');

-- ============================================================================
-- 9. إشعارات تجريبية
-- ============================================================================

INSERT INTO notifications (id, user_id, title, message, type, is_read) VALUES
('notif-001', 'user-020', 'تم نشر مذكرتك', 'تمت الموافقة على مذكرة "تأثير درجة الحرارة على الخواص الميكانيكية" ونشرها بنجاح.', 'success', TRUE),
('notif-002', 'user-021', 'تم نشر مذكرتك', 'تمت الموافقة على مذكرة "تصميم وتنفيذ نظام مراقبة ذكي" ونشرها بنجاح.', 'success', TRUE),
('notif-003', 'user-023', 'مذكرتك قيد المراجعة', 'تم إرسال مذكرتك للمراجعة من قبل لجنة التقييم.', 'info', FALSE),
('notif-004', 'user-001', 'وثيقة جديدة تنتظر الموافقة', 'تم رفع وثيقة جديدة من قبل طالب في كلية التكنولوجيا.', 'new_document', FALSE),
('notif-005', 'user-003', 'تم تعيينك كمراجع', 'تم تعيينك كمراجع لمذكرة جديدة في قسم الهندسة الميكانيكية.', 'info', FALSE);

-- ============================================================================
-- 10. سجل نشاطات تجريبي
-- ============================================================================

INSERT INTO activity_logs (id, user_id, action, entity_type, entity_id, details) VALUES
('log-001', 'user-001', 'login', NULL, NULL, '{"ip": "192.168.1.100", "browser": "Chrome 120"}'),
('log-002', 'user-020', 'create_document', 'document', 'doc-001', '{"title": "تأثير درجة الحرارة على الخواص الميكانيكية للفولاذ المقاوم للصدأ"}'),
('log-003', 'user-003', 'approve_document', 'document', 'doc-001', '{"reviewer": "د. أحمد بوزيد", "status": "approved"}'),
('log-004', NULL, 'view_document', 'document', 'doc-004', '{"visitor": "anonymous", "source": "search"}'),
('log-005', NULL, 'download_document', 'document', 'doc-011', '{"visitor": "anonymous", "source": "direct"}'),
('log-006', 'user-023', 'search', NULL, NULL, '{"query": "تعلم عميق", "results_count": 3}'),
('log-007', 'user-001', 'update_settings', 'settings', 'config-001', '{"changed_fields": ["contact_email"]}'),
('log-008', 'user-024', 'create_document', 'document', 'doc-005', '{"title": "أثر السياسة النقدية على النمو الاقتصادي في الجزائر"}');

-- ============================================================================
-- 11. مفضلات تجريبية
-- ============================================================================

INSERT INTO bookmarks (id, user_id, document_id, notes, folder) VALUES
('bm-001', 'user-020', 'doc-004', 'مرجع مهم لمشروع التخرج', 'مراجع'),
('bm-002', 'user-020', 'doc-011', 'دراسة متعلقة بموضوع البحث', 'مراجع'),
('bm-003', 'user-023', 'doc-001', 'مثال جيد لمنهجية البحث', 'منهجية'),
('bm-004', 'user-029', 'doc-010', 'نفس تخصص البحث', 'عام'),
('bm-005', 'user-031', 'doc-005', 'مرجع اقتصادي مهم', 'مراجع');

-- ============================================================================
-- 12. مراجعات تجريبية
-- ============================================================================

INSERT INTO document_reviews (id, document_id, reviewer_id, status, comments, rating, review_type, reviewed_at) VALUES
('rev-001', 'doc-001', 'user-003', 'approved', 'عمل ممتاز. المنهجية سليمة والنتائج مقنعة. يُنصح بنشره.', 5, 'content', '2025-06-10 09:00:00'),
('rev-002', 'doc-004', 'user-004', 'approved', 'بحث متميز في مجال التعلم العميق. النتائج واعدة جداً.', 5, 'content', '2025-05-15 14:00:00'),
('rev-003', 'doc-005', 'user-005', 'approved', 'أطروحة شاملة ومتعمقة. التحليل الإحصائي دقيق.', 4, 'content', '2024-09-10 10:30:00'),
('rev-004', 'doc-006', 'user-006', 'approved', 'دراسة قانونية مهمة. التحليل المقارن ممتاز.', 4, 'content', '2025-06-28 11:00:00'),
('rev-005', 'doc-009', 'user-009', 'approved', 'أطروحة علمية رصينة. الإطار النظري متين.', 5, 'content', '2024-11-15 09:30:00');

-- ============================================================================
-- 13. إحصائيات يومية تجريبية
-- ============================================================================

INSERT INTO document_statistics (id, document_id, stat_date, views_count, downloads_count, unique_visitors, source) VALUES
('stat-001', 'doc-004', '2026-03-17', 45, 12, 38, 'search'),
('stat-002', 'doc-004', '2026-03-16', 52, 15, 41, 'search'),
('stat-003', 'doc-004', '2026-03-15', 38, 8, 32, 'direct'),
('stat-004', 'doc-011', '2026-03-17', 67, 23, 55, 'search'),
('stat-005', 'doc-011', '2026-03-16', 71, 28, 58, 'referral'),
('stat-006', 'doc-010', '2026-03-17', 42, 10, 35, 'search'),
('stat-007', 'doc-001', '2026-03-17', 28, 7, 22, 'direct'),
('stat-008', 'doc-005', '2026-03-17', 33, 9, 27, 'search');

-- ============================================================================
-- نهاية ملف بيانات البذور
-- ============================================================================

-- ============================================================================
-- ملخص البيانات المُدرجة:
-- ============================================================================
-- الإعدادات:         1 سجل
-- السنوات الجامعية:   5 سجلات
-- الكليات:           10 كليات
-- التخصصات:          40 تخصصاً
-- المستخدمون:         26 مستخدم (2 مدير + 12 مشرف + 12 طالب)
-- الكلمات المفتاحية:  50 كلمة مفتاحية
-- الوثائق:           12 وثيقة تجريبية
-- روابط الكلمات:     48 رابطاً
-- الإشعارات:         5 إشعارات
-- سجل النشاطات:      8 سجلات
-- المفضلات:          5 إشارات مرجعية
-- المراجعات:         5 مراجعات
-- الإحصائيات:         8 سجلات يومية
-- ============================================================================
