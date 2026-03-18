/* ===================================
   المستودع الرقمي الجامعي الذكي
   Main Application JavaScript
   ================================== */

// ---- Global State ----
const APP = {
  faculties: [],
  specializations: [],
  documents: [],
  currentUser: null,
  theme: localStorage.getItem('theme') || 'light',
  currentPage: 1,
  perPage: 9,
  filters: {
    faculty: '',
    specialization: '',
    level: '',
    docType: '',
    year: '',
    sort: 'newest',
    search: ''
  }
};

// ---- Faculty Data (embedded for fast loading) ----
const FACULTIES_DATA = [
  { id: "fac-tech", name_ar: "كلية التكنولوجيا", name_en: "Faculty of Technology", icon: "fa-microchip", color: "#2E7D6F", description: "تضم أقسام الهندسة الميكانيكية والكهربائية والمدنية والطرائق", doc_count: 245 },
  { id: "fac-sci", name_ar: "كلية العلوم الدقيقة", name_en: "Faculty of Exact Sciences", icon: "fa-atom", color: "#1B5E4F", description: "تشمل الرياضيات والفيزياء والكيمياء والإعلام الآلي", doc_count: 312 },
  { id: "fac-nat", name_ar: "كلية العلوم الطبيعية و الحياة", name_en: "Faculty of Natural & Life Sciences", icon: "fa-leaf", color: "#4CAF50", description: "تضم علوم الطبيعة والحياة والفلاحة والبيولوجيا", doc_count: 198 },
  { id: "fac-soc", name_ar: "كلية العلوم الاجتماعية و الإنسانية", name_en: "Faculty of Social & Human Sciences", icon: "fa-users", color: "#B8860B", description: "تشمل علم النفس والتاريخ والإعلام والاتصال", doc_count: 276 },
  { id: "fac-eco", name_ar: "كلية العلوم الاقتصادية و التجارية و التسيير", name_en: "Faculty of Economics, Commerce & Management", icon: "fa-chart-line", color: "#D4A843", description: "تضم العلوم الاقتصادية والتجارية والمالية وعلوم التسيير", doc_count: 334 },
  { id: "fac-isl", name_ar: "كلية العلوم الإسلامية و الشريعة", name_en: "Faculty of Islamic Sciences & Sharia", icon: "fa-mosque", color: "#2E7D6F", description: "تشمل أصول الدين والحضارة الإسلامية والشريعة", doc_count: 187 },
  { id: "fac-lit", name_ar: "كلية الآداب و اللغات", name_en: "Faculty of Letters & Languages", icon: "fa-book-open", color: "#8B6914", description: "تضم اللغة العربية والفرنسية والإنجليزية والترجمة", doc_count: 289 },
  { id: "fac-law", name_ar: "كلية الحقوق و العلوم السياسية", name_en: "Faculty of Law & Political Sciences", icon: "fa-balance-scale", color: "#1B5E4F", description: "تشمل القانون العام والخاص والعلوم السياسية", doc_count: 256 },
  { id: "fac-med", name_ar: "كلية الطب", name_en: "Faculty of Medicine", icon: "fa-stethoscope", color: "#C0392B", description: "تضم مختلف التخصصات الطبية والصحية", doc_count: 145 },
  { id: "fac-eng", name_ar: "كلية الهندسة", name_en: "Faculty of Engineering", icon: "fa-drafting-compass", color: "#34495E", description: "تضم التخصصات الهندسية المتقدمة والتطبيقية", doc_count: 167 }
];

const SPECIALIZATIONS_DATA = [
  { id: "sp-mech", name_ar: "هندسة ميكانيكية", faculty_id: "fac-tech", doc_count: 56 },
  { id: "sp-elec", name_ar: "هندسة كهربائية", faculty_id: "fac-tech", doc_count: 48 },
  { id: "sp-petro", name_ar: "هندسة الطرائق و البتروكيمياء", faculty_id: "fac-tech", doc_count: 42 },
  { id: "sp-civil", name_ar: "الهندسة المدنية و الري", faculty_id: "fac-tech", doc_count: 55 },
  { id: "sp-techcom", name_ar: "جذع مشترك تكنولوجيا", faculty_id: "fac-tech", doc_count: 44 },
  { id: "sp-math", name_ar: "رياضيات", faculty_id: "fac-sci", doc_count: 67 },
  { id: "sp-phys", name_ar: "فيزياء", faculty_id: "fac-sci", doc_count: 72 },
  { id: "sp-matter", name_ar: "علوم المادة", faculty_id: "fac-sci", doc_count: 58 },
  { id: "sp-cs", name_ar: "إعلام آلي", faculty_id: "fac-sci", doc_count: 63 },
  { id: "sp-chem", name_ar: "كيمياء", faculty_id: "fac-sci", doc_count: 52 },
  { id: "sp-natlife", name_ar: "علوم الطبيعة و الحياة", faculty_id: "fac-nat", doc_count: 68 },
  { id: "sp-agri", name_ar: "قسم الفلاحة", faculty_id: "fac-nat", doc_count: 62 },
  { id: "sp-bio", name_ar: "قسم البيولوجيا", faculty_id: "fac-nat", doc_count: 68 },
  { id: "sp-media", name_ar: "الإعلام و الاتصال", faculty_id: "fac-soc", doc_count: 45 },
  { id: "sp-hist", name_ar: "التاريخ", faculty_id: "fac-soc", doc_count: 48 },
  { id: "sp-psych", name_ar: "علم النفس", faculty_id: "fac-soc", doc_count: 52 },
  { id: "sp-psychedu", name_ar: "علم النفس و علوم التربية", faculty_id: "fac-soc", doc_count: 43 },
  { id: "sp-socsci", name_ar: "علوم اجتماعية", faculty_id: "fac-soc", doc_count: 47 },
  { id: "sp-humsci", name_ar: "علوم إنسانية", faculty_id: "fac-soc", doc_count: 41 },
  { id: "sp-econ", name_ar: "العلوم الاقتصادية", faculty_id: "fac-eco", doc_count: 72 },
  { id: "sp-econcom", name_ar: "العلوم الاقتصادية و التجارية و علوم التسيير", faculty_id: "fac-eco", doc_count: 65 },
  { id: "sp-comsci", name_ar: "العلوم التجارية", faculty_id: "fac-eco", doc_count: 58 },
  { id: "sp-finacc", name_ar: "العلوم المالية و المحاسبية", faculty_id: "fac-eco", doc_count: 71 },
  { id: "sp-mgmt", name_ar: "علوم التسيير", faculty_id: "fac-eco", doc_count: 68 },
  { id: "sp-islcom", name_ar: "جذع مشترك علوم إسلامية", faculty_id: "fac-isl", doc_count: 38 },
  { id: "sp-relfound", name_ar: "قسم أصول الدين", faculty_id: "fac-isl", doc_count: 52 },
  { id: "sp-islciv", name_ar: "قسم الحضارة الإسلامية", faculty_id: "fac-isl", doc_count: 48 },
  { id: "sp-sharia", name_ar: "قسم الشريعة", faculty_id: "fac-isl", doc_count: 49 },
  { id: "sp-arabic", name_ar: "اللغة و الأدب العربي", faculty_id: "fac-lit", doc_count: 78 },
  { id: "sp-french", name_ar: "اللغة و الأدب الفرنسي", faculty_id: "fac-lit", doc_count: 65 },
  { id: "sp-english", name_ar: "اللغة و الأدب الإنجليزي", faculty_id: "fac-lit", doc_count: 72 },
  { id: "sp-trans", name_ar: "قسم الترجمة", faculty_id: "fac-lit", doc_count: 74 },
  { id: "sp-polsci", name_ar: "قسم العلوم السياسية", faculty_id: "fac-law", doc_count: 82 },
  { id: "sp-publaw", name_ar: "قسم القانون العام", faculty_id: "fac-law", doc_count: 88 },
  { id: "sp-privlaw", name_ar: "قسم القانون الخاص", faculty_id: "fac-law", doc_count: 86 },
  { id: "sp-genmed", name_ar: "الطب العام", faculty_id: "fac-med", doc_count: 78 },
  { id: "sp-pharm", name_ar: "الصيدلة", faculty_id: "fac-med", doc_count: 67 },
  { id: "sp-archeng", name_ar: "الهندسة المعمارية", faculty_id: "fac-eng", doc_count: 56 },
  { id: "sp-indeng", name_ar: "الهندسة الصناعية", faculty_id: "fac-eng", doc_count: 55 },
  { id: "sp-autoeng", name_ar: "الأتمتة و التحكم", faculty_id: "fac-eng", doc_count: 56 }
];

const DOCUMENTS_DATA = [
  { id: "doc-001", title: "تأثير درجة الحرارة على الخواص الميكانيكية للفولاذ المقاوم للصدأ", abstract: "تهدف هذه الدراسة إلى تحليل تأثير درجات الحرارة المرتفعة على الخواص الميكانيكية للفولاذ المقاوم للصدأ من النوع 304L. تم إجراء اختبارات الشد والصلابة عند درجات حرارة مختلفة تتراوح بين 25 و800 درجة مئوية.", author: "محمد بن علي", supervisor: "د. أحمد بوزيد", faculty_id: "fac-tech", specialization_id: "sp-mech", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 120, downloads: 234, views: 567, keywords: ["فولاذ مقاوم للصدأ", "خواص ميكانيكية", "درجة حرارة", "اختبار شد"], status: "منشور" },
  { id: "doc-002", title: "تصميم وتنفيذ نظام مراقبة ذكي باستخدام إنترنت الأشياء", abstract: "يقدم هذا البحث تصميم وتنفيذ نظام مراقبة ذكي يعتمد على تقنيات إنترنت الأشياء (IoT) لمراقبة البيئة المحيطة في المنشآت الصناعية. يستخدم النظام حساسات متعددة متصلة بمتحكم Arduino ولوحة Raspberry Pi.", author: "فاطمة الزهراء شريف", supervisor: "د. عبد الرحمن مساعد", faculty_id: "fac-tech", specialization_id: "sp-elec", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 98, downloads: 189, views: 423, keywords: ["إنترنت الأشياء", "نظام مراقبة", "Arduino", "Raspberry Pi"], status: "منشور" },
  { id: "doc-003", title: "دراسة تحليلية لمعادلات شرودينغر غير الخطية", abstract: "تتناول هذه الأطروحة دراسة تحليلية معمقة لمعادلات شرودينغر غير الخطية باستخدام طرق التحليل العددي والرياضي. تم التركيز على إيجاد حلول تحليلية دقيقة لمعادلة شرودينغر غير الخطية مع جهد تربيعي.", author: "يوسف بن عمر", supervisor: "أ.د. خالد لعريبي", faculty_id: "fac-sci", specialization_id: "sp-phys", level: "دكتوراه", doc_type: "أطروحة", year: "2023/2024", language: "العربية", pages: 245, downloads: 312, views: 789, keywords: ["معادلة شرودينغر", "تحليل عددي", "فيزياء نظرية", "ميكانيكا كمية"], status: "منشور" },
  { id: "doc-004", title: "خوارزميات التعلم العميق لتصنيف الصور الطبية", abstract: "يقدم هذا البحث نظاماً متقدماً لتصنيف الصور الطبية باستخدام خوارزميات التعلم العميق. تم تطوير نموذج شبكة عصبية تلافيفية (CNN) محسّن لتشخيص أمراض الرئة من صور الأشعة السينية بدقة تصل إلى 97.5%.", author: "أمينة بلقاسم", supervisor: "د. سمير حمادي", faculty_id: "fac-sci", specialization_id: "sp-cs", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "الفرنسية", pages: 135, downloads: 456, views: 1023, keywords: ["تعلم عميق", "تصنيف صور", "شبكة عصبية", "تشخيص طبي"], status: "منشور" },
  { id: "doc-005", title: "أثر السياسة النقدية على النمو الاقتصادي في الجزائر", abstract: "تهدف هذه الدراسة إلى تحليل أثر السياسة النقدية على معدلات النمو الاقتصادي في الجزائر خلال الفترة 2000-2024. تم استخدام نماذج الانحدار المتعدد وتحليل السلاسل الزمنية.", author: "عبد الله مقران", supervisor: "أ.د. نورالدين شيخي", faculty_id: "fac-eco", specialization_id: "sp-econ", level: "دكتوراه", doc_type: "أطروحة", year: "2023/2024", language: "العربية", pages: 278, downloads: 287, views: 654, keywords: ["سياسة نقدية", "نمو اقتصادي", "الجزائر", "سلاسل زمنية"], status: "منشور" },
  { id: "doc-006", title: "الحماية القانونية للبيئة في التشريع الجزائري", abstract: "تتناول هذه المذكرة دراسة الإطار القانوني لحماية البيئة في التشريع الجزائري، مع التركيز على آليات الرقابة والجزاءات المترتبة على المخالفات البيئية.", author: "سارة بن خليف", supervisor: "د. إبراهيم بوخلوة", faculty_id: "fac-law", specialization_id: "sp-publaw", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 112, downloads: 198, views: 445, keywords: ["حماية البيئة", "قانون بيئي", "تشريع جزائري", "جزاءات"], status: "منشور" },
  { id: "doc-007", title: "التنوع البيولوجي في واحات وادي سوف: دراسة ميدانية", abstract: "تقدم هذه الدراسة الميدانية مسحاً شاملاً للتنوع البيولوجي في واحات منطقة وادي سوف بالجنوب الشرقي الجزائري. تم حصر وتوثيق الأنواع النباتية والحيوانية المتواجدة في المنطقة.", author: "نور الهدى بلعباس", supervisor: "د. مصطفى قويدر", faculty_id: "fac-nat", specialization_id: "sp-bio", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 145, downloads: 167, views: 389, keywords: ["تنوع بيولوجي", "واحات", "وادي سوف", "بيئة"], status: "منشور" },
  { id: "doc-008", title: "الترجمة الأدبية بين الأمانة والتصرف: رواية الغريب لألبير كامو نموذجاً", abstract: "يتناول هذا البحث إشكالية الترجمة الأدبية من الفرنسية إلى العربية من خلال دراسة مقارنة لترجمات رواية الغريب لألبير كامو.", author: "ليلى حسيني", supervisor: "د. عمار بوعكاز", faculty_id: "fac-lit", specialization_id: "sp-trans", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 108, downloads: 145, views: 312, keywords: ["ترجمة أدبية", "ألبير كامو", "الغريب", "ترجمة فرنسية عربية"], status: "منشور" },
  { id: "doc-009", title: "أحكام الوقف في الفقه الإسلامي وتطبيقاته المعاصرة", abstract: "تتناول هذه الدراسة أحكام الوقف في الفقه الإسلامي من خلال استعراض آراء المذاهب الفقهية الأربعة، مع التركيز على تطبيقات الوقف المعاصرة ودوره في التنمية.", author: "إبراهيم بن صالح", supervisor: "أ.د. عبد القادر زرقة", faculty_id: "fac-isl", specialization_id: "sp-sharia", level: "دكتوراه", doc_type: "أطروحة", year: "2023/2024", language: "العربية", pages: 320, downloads: 234, views: 567, keywords: ["وقف", "فقه إسلامي", "مذاهب فقهية", "تنمية"], status: "منشور" },
  { id: "doc-010", title: "أثر وسائل التواصل الاجتماعي على التحصيل الدراسي لدى طلبة الجامعة", abstract: "تهدف هذه الدراسة إلى الكشف عن أثر استخدام وسائل التواصل الاجتماعي على التحصيل الدراسي لدى عينة من طلبة جامعة الوادي.", author: "خديجة بوعلام", supervisor: "د. رشيد بن ناصر", faculty_id: "fac-soc", specialization_id: "sp-psych", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 95, downloads: 378, views: 890, keywords: ["وسائل تواصل اجتماعي", "تحصيل دراسي", "طلبة جامعة", "منهج وصفي"], status: "منشور" },
  { id: "doc-011", title: "Optimization of Solar Panel Efficiency in Saharan Climate Conditions", abstract: "This research investigates the optimization of photovoltaic solar panel efficiency under the extreme climatic conditions of the Saharan region in southern Algeria.", author: "كريم بوزيان", supervisor: "أ.د. محمد العربي شعبان", faculty_id: "fac-tech", specialization_id: "sp-elec", level: "دكتوراه", doc_type: "مقال علمي", year: "2024/2025", language: "الإنجليزية", pages: 18, downloads: 523, views: 1245, keywords: ["solar energy", "photovoltaic", "Saharan climate", "optimization"], status: "منشور" },
  { id: "doc-012", title: "المحاسبة الإبداعية وأثرها على جودة المعلومات المالية", abstract: "تسعى هذه الدراسة لتحليل ممارسات المحاسبة الإبداعية وتأثيرها على جودة وموثوقية المعلومات المالية المقدمة في القوائم المالية للشركات الجزائرية.", author: "رضا ملياني", supervisor: "د. عيسى بن عودة", faculty_id: "fac-eco", specialization_id: "sp-finacc", level: "ماستر", doc_type: "مذكرة", year: "2024/2025", language: "العربية", pages: 118, downloads: 267, views: 534, keywords: ["محاسبة إبداعية", "معلومات مالية", "قوائم مالية", "بورصة"], status: "منشور" }
];

// ---- Initialization ----
document.addEventListener('DOMContentLoaded', () => {
  APP.faculties = FACULTIES_DATA;
  APP.specializations = SPECIALIZATIONS_DATA;
  APP.documents = DOCUMENTS_DATA;
  
  initTheme();
  initNavbar();
  initBackToTop();
  initAnimations();
  initMobileHelpers();
  
  // Check auth state
  const savedUser = localStorage.getItem('currentUser');
  if (savedUser) {
    APP.currentUser = JSON.parse(savedUser);
    updateAuthUI();
  }
  
  // Page-specific init
  const page = document.body.dataset.page;
  if (page === 'home') initHomePage();
  if (page === 'browse') initBrowsePage();
  if (page === 'search') initSearchPage();
  if (page === 'document') initDocumentPage();
  if (page === 'login') initLoginPage();
  if (page === 'register') initRegisterPage();
  if (page === 'dashboard') initDashboardPage();
});

// ---- Theme Management ----
function initTheme() {
  document.documentElement.setAttribute('data-theme', APP.theme);
  updateThemeIcon();
  
  document.querySelectorAll('.theme-toggle').forEach(btn => {
    btn.addEventListener('click', toggleTheme);
  });
}

function toggleTheme() {
  APP.theme = APP.theme === 'light' ? 'dark' : 'light';
  document.documentElement.setAttribute('data-theme', APP.theme);
  localStorage.setItem('theme', APP.theme);
  updateThemeIcon();
}

function updateThemeIcon() {
  document.querySelectorAll('.theme-toggle i').forEach(icon => {
    icon.className = APP.theme === 'light' ? 'fas fa-moon' : 'fas fa-sun';
  });
}

// ---- Navbar ----
function initNavbar() {
  const navbar = document.querySelector('.navbar');
  if (!navbar) return;
  
  window.addEventListener('scroll', () => {
    navbar.classList.toggle('scrolled', window.scrollY > 20);
  });
  
  const toggle = document.querySelector('.nav-toggle');
  const links = document.querySelector('.nav-links');
  if (toggle && links) {
    toggle.addEventListener('click', () => {
      links.classList.toggle('active');
    });
    
    document.addEventListener('click', (e) => {
      if (!toggle.contains(e.target) && !links.contains(e.target)) {
        links.classList.remove('active');
      }
    });
  }
}

// ---- Back to Top ----
function initBackToTop() {
  const btn = document.querySelector('.back-to-top');
  if (!btn) return;
  
  window.addEventListener('scroll', () => {
    btn.classList.toggle('visible', window.scrollY > 400);
  });
  
  btn.addEventListener('click', () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });
}

// ---- Scroll Animations ----
function initAnimations() {
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible');
      }
    });
  }, { threshold: 0.1, rootMargin: '0px 0px -50px 0px' });
  
  document.querySelectorAll('.fade-in').forEach(el => observer.observe(el));
  
  // Stagger children
  const staggerObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        const children = entry.target.children;
        Array.from(children).forEach((child, i) => {
          setTimeout(() => child.classList.add('visible'), i * 100);
        });
      }
    });
  }, { threshold: 0.1 });
  
  document.querySelectorAll('.stagger').forEach(el => staggerObserver.observe(el));
}

// ---- Mobile Helpers ----
function initMobileHelpers() {
  // Filter toggle for browse/search pages
  const filterToggle = document.querySelector('.filter-toggle-btn');
  const sidebar = document.querySelector('.sidebar-filter');
  const overlay = document.querySelector('.sidebar-overlay');
  
  if (filterToggle && sidebar) {
    filterToggle.addEventListener('click', () => {
      sidebar.classList.toggle('mobile-visible');
      if (overlay) overlay.classList.toggle('active');
      const isOpen = sidebar.classList.contains('mobile-visible');
      filterToggle.innerHTML = isOpen 
        ? '<i class="fas fa-times"></i> إغلاق الفلاتر'
        : '<i class="fas fa-filter"></i> عرض الفلاتر';
    });
    
    if (overlay) {
      overlay.addEventListener('click', () => {
        sidebar.classList.remove('mobile-visible');
        overlay.classList.remove('active');
        filterToggle.innerHTML = '<i class="fas fa-filter"></i> عرض الفلاتر';
      });
    }
  }
  
  // Dashboard sidebar toggle
  const dashToggle = document.querySelector('.dash-mobile-toggle');
  const dashSidebar = document.querySelector('.dash-sidebar');
  const dashOverlay = document.querySelector('.dash-overlay');
  
  if (dashToggle && dashSidebar) {
    dashToggle.addEventListener('click', () => {
      dashSidebar.classList.toggle('mobile-visible');
      if (dashOverlay) dashOverlay.classList.toggle('active');
    });
    
    if (dashOverlay) {
      dashOverlay.addEventListener('click', () => {
        dashSidebar.classList.remove('mobile-visible');
        dashOverlay.classList.remove('active');
      });
    }
    
    // Close dash sidebar when a nav item is clicked on mobile
    document.querySelectorAll('.dash-nav-item').forEach(item => {
      item.addEventListener('click', () => {
        if (window.innerWidth <= 1023) {
          dashSidebar.classList.remove('mobile-visible');
          if (dashOverlay) dashOverlay.classList.remove('active');
        }
      });
    });
  }

  // Close mobile nav on link click
  const navLinks = document.querySelector('.nav-links');
  if (navLinks) {
    navLinks.querySelectorAll('.nav-link').forEach(link => {
      link.addEventListener('click', () => {
        navLinks.classList.remove('active');
      });
    });
  }

  // Handle resize - reset mobile states
  let resizeTimer;
  window.addEventListener('resize', () => {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(() => {
      if (window.innerWidth > 1023) {
        if (sidebar) sidebar.classList.remove('mobile-visible');
        if (overlay) overlay.classList.remove('active');
        if (dashSidebar) dashSidebar.classList.remove('mobile-visible');
        if (dashOverlay) dashOverlay.classList.remove('active');
        if (navLinks) navLinks.classList.remove('active');
        if (filterToggle) filterToggle.innerHTML = '<i class="fas fa-filter"></i> عرض الفلاتر';
      }
    }, 250);
  });
}

// ---- Auth Management ----
function updateAuthUI() {
  const authBtns = document.querySelector('.auth-buttons');
  const userMenu = document.querySelector('.user-menu');
  
  if (APP.currentUser) {
    if (authBtns) authBtns.style.display = 'none';
    if (userMenu) {
      userMenu.style.display = 'flex';
      const nameEl = userMenu.querySelector('.user-name');
      const avatarEl = userMenu.querySelector('.user-avatar');
      if (nameEl) nameEl.textContent = APP.currentUser.full_name;
      if (avatarEl) avatarEl.textContent = APP.currentUser.full_name.charAt(0);
    }
  } else {
    if (authBtns) authBtns.style.display = 'flex';
    if (userMenu) userMenu.style.display = 'none';
  }
}

function login(email, password) {
  const users = [
    { id: "user-001", full_name: "المدير العام", email: "admin@univ-eloued.dz", password: "admin123", role: "مدير" },
    { id: "user-002", full_name: "د. أحمد بوزيد", email: "supervisor@univ-eloued.dz", password: "super123", role: "مشرف" },
    { id: "user-003", full_name: "محمد بن علي", email: "student@univ-eloued.dz", password: "student123", role: "طالب" }
  ];
  
  const user = users.find(u => u.email === email && u.password === password);
  if (user) {
    APP.currentUser = user;
    localStorage.setItem('currentUser', JSON.stringify(user));
    return { success: true, user };
  }
  return { success: false, message: 'البريد الإلكتروني أو كلمة المرور غير صحيحة' };
}

function logout() {
  APP.currentUser = null;
  localStorage.removeItem('currentUser');
  window.location.href = 'index.html';
}

// ---- Helpers ----
function getFacultyById(id) {
  return FACULTIES_DATA.find(f => f.id === id);
}

function getSpecById(id) {
  return SPECIALIZATIONS_DATA.find(s => s.id === id);
}

function getSpecsByFaculty(facultyId) {
  return SPECIALIZATIONS_DATA.filter(s => s.faculty_id === facultyId);
}

function getDocTypeBadgeClass(type) {
  const map = { 'مذكرة': 'badge-memoir', 'أطروحة': 'badge-thesis', 'مقال علمي': 'badge-article', 'تقرير': 'badge-report' };
  return map[type] || 'badge-memoir';
}

function formatNumber(num) {
  if (num >= 1000) return (num / 1000).toFixed(1) + 'K';
  return num.toString();
}

function showToast(message, type = 'success') {
  const existing = document.querySelector('.toast');
  if (existing) existing.remove();
  
  const toast = document.createElement('div');
  toast.className = `toast toast-${type}`;
  toast.innerHTML = `
    <i class="fas fa-${type === 'success' ? 'check-circle' : type === 'error' ? 'exclamation-circle' : 'info-circle'}"></i>
    <span>${message}</span>
  `;
  document.body.appendChild(toast);
  
  setTimeout(() => toast.classList.add('show'), 50);
  setTimeout(() => {
    toast.classList.remove('show');
    setTimeout(() => toast.remove(), 300);
  }, 3000);
}

// ---- Card Renderers ----
function renderFacultyCard(faculty) {
  const specs = getSpecsByFaculty(faculty.id);
  return `
    <a href="browse.html?faculty=${faculty.id}" class="faculty-card" style="--card-color: ${faculty.color}">
      <div class="faculty-icon" style="background: linear-gradient(135deg, ${faculty.color}, ${faculty.color}99)">
        <i class="fas ${faculty.icon}"></i>
      </div>
      <h3 class="faculty-name">${faculty.name_ar}</h3>
      <p class="faculty-desc">${faculty.description}</p>
      <div class="faculty-meta">
        <span class="faculty-count"><i class="fas fa-file-alt"></i> ${faculty.doc_count} وثيقة</span>
        <span class="faculty-count"><i class="fas fa-layer-group"></i> ${specs.length} تخصص</span>
        <span class="faculty-arrow"><i class="fas fa-arrow-left"></i></span>
      </div>
    </a>
  `;
}

function renderDocCard(doc) {
  const faculty = getFacultyById(doc.faculty_id);
  const spec = getSpecById(doc.specialization_id);
  return `
    <div class="doc-card">
      <div class="doc-card-header">
        <span class="doc-type-badge ${getDocTypeBadgeClass(doc.doc_type)}">
          <i class="fas fa-file-alt"></i> ${doc.doc_type}
        </span>
        <span class="doc-level-badge">${doc.level}</span>
      </div>
      <h3 class="doc-title">
        <a href="document.html?id=${doc.id}">${doc.title}</a>
      </h3>
      <p class="doc-abstract">${doc.abstract}</p>
      <div class="doc-meta">
        <span class="doc-meta-item"><i class="fas fa-user"></i> ${doc.author}</span>
        <span class="doc-meta-item"><i class="fas fa-calendar"></i> ${doc.year}</span>
        ${faculty ? `<span class="doc-meta-item"><i class="fas fa-university"></i> ${faculty.name_ar}</span>` : ''}
      </div>
      <div class="doc-keywords">
        ${(doc.keywords || []).slice(0, 3).map(k => `<span class="doc-keyword">${k}</span>`).join('')}
      </div>
      <div class="doc-footer">
        <div class="doc-stats">
          <span class="doc-stat"><i class="fas fa-eye"></i> ${formatNumber(doc.views)}</span>
          <span class="doc-stat"><i class="fas fa-download"></i> ${formatNumber(doc.downloads)}</span>
          <span class="doc-stat"><i class="fas fa-file"></i> ${doc.pages} ص</span>
        </div>
        <a href="document.html?id=${doc.id}" class="btn btn-sm btn-outline">عرض <i class="fas fa-arrow-left"></i></a>
      </div>
    </div>
  `;
}

// ---- Home Page ----
function initHomePage() {
  renderFacultiesGrid();
  renderLatestDocs();
  animateCounters();
}

function renderFacultiesGrid() {
  const grid = document.getElementById('faculties-grid');
  if (!grid) return;
  grid.innerHTML = FACULTIES_DATA.map(f => renderFacultyCard(f)).join('');
}

function renderLatestDocs() {
  const grid = document.getElementById('latest-docs');
  if (!grid) return;
  const sorted = [...DOCUMENTS_DATA].sort((a, b) => b.views - a.views).slice(0, 6);
  grid.innerHTML = sorted.map(d => renderDocCard(d)).join('');
}

function animateCounters() {
  document.querySelectorAll('[data-count]').forEach(el => {
    const target = parseInt(el.dataset.count);
    const duration = 2000;
    const step = target / (duration / 16);
    let current = 0;
    
    const observer = new IntersectionObserver(entries => {
      if (entries[0].isIntersecting) {
        const timer = setInterval(() => {
          current += step;
          if (current >= target) {
            current = target;
            clearInterval(timer);
          }
          el.textContent = Math.floor(current).toLocaleString('ar-SA');
        }, 16);
        observer.disconnect();
      }
    });
    observer.observe(el);
  });
}

// ---- Browse Page ----
function initBrowsePage() {
  const params = new URLSearchParams(window.location.search);
  const facultyId = params.get('faculty');
  const specId = params.get('spec');
  
  if (facultyId) {
    APP.filters.faculty = facultyId;
  }
  if (specId) {
    APP.filters.specialization = specId;
  }
  
  renderBrowseFilters();
  renderBrowseResults();
  setupBrowseEvents();
}

function renderBrowseFilters() {
  const container = document.getElementById('browse-filters');
  if (!container) return;
  
  // Faculty filter
  let html = `
    <div class="filter-group">
      <h4 class="filter-heading"><i class="fas fa-university"></i> الكلية</h4>
      <div class="filter-options">
        <label class="filter-option ${!APP.filters.faculty ? 'active' : ''}">
          <input type="radio" name="faculty" value="" ${!APP.filters.faculty ? 'checked' : ''}>
          <span>جميع الكليات</span>
        </label>
        ${FACULTIES_DATA.map(f => `
          <label class="filter-option ${APP.filters.faculty === f.id ? 'active' : ''}">
            <input type="radio" name="faculty" value="${f.id}" ${APP.filters.faculty === f.id ? 'checked' : ''}>
            <span>${f.name_ar}</span>
            <span class="filter-count">${f.doc_count}</span>
          </label>
        `).join('')}
      </div>
    </div>
  `;
  
  // Specialization filter
  const specs = APP.filters.faculty ? getSpecsByFaculty(APP.filters.faculty) : SPECIALIZATIONS_DATA;
  html += `
    <div class="filter-group">
      <h4 class="filter-heading"><i class="fas fa-layer-group"></i> التخصص</h4>
      <div class="filter-options" id="spec-options">
        <label class="filter-option ${!APP.filters.specialization ? 'active' : ''}">
          <input type="radio" name="spec" value="" ${!APP.filters.specialization ? 'checked' : ''}>
          <span>جميع التخصصات</span>
        </label>
        ${specs.map(s => `
          <label class="filter-option ${APP.filters.specialization === s.id ? 'active' : ''}">
            <input type="radio" name="spec" value="${s.id}" ${APP.filters.specialization === s.id ? 'checked' : ''}>
            <span>${s.name_ar}</span>
            <span class="filter-count">${s.doc_count}</span>
          </label>
        `).join('')}
      </div>
    </div>
  `;
  
  // Level filter
  html += `
    <div class="filter-group">
      <h4 class="filter-heading"><i class="fas fa-graduation-cap"></i> المستوى</h4>
      <div class="filter-options">
        ${['', 'ليسانس', 'ماستر', 'دكتوراه'].map(l => `
          <label class="filter-option ${APP.filters.level === l ? 'active' : ''}">
            <input type="radio" name="level" value="${l}" ${APP.filters.level === l ? 'checked' : ''}>
            <span>${l || 'جميع المستويات'}</span>
          </label>
        `).join('')}
      </div>
    </div>
  `;
  
  // Doc type filter
  html += `
    <div class="filter-group">
      <h4 class="filter-heading"><i class="fas fa-file-alt"></i> نوع الوثيقة</h4>
      <div class="filter-options">
        ${['', 'مذكرة', 'أطروحة', 'مقال علمي', 'تقرير'].map(t => `
          <label class="filter-option ${APP.filters.docType === t ? 'active' : ''}">
            <input type="radio" name="docType" value="${t}" ${APP.filters.docType === t ? 'checked' : ''}>
            <span>${t || 'جميع الأنواع'}</span>
          </label>
        `).join('')}
      </div>
    </div>
  `;
  
  // Year filter
  html += `
    <div class="filter-group">
      <h4 class="filter-heading"><i class="fas fa-calendar-alt"></i> السنة الجامعية</h4>
      <div class="filter-options">
        ${['', '2024/2025', '2023/2024', '2022/2023'].map(y => `
          <label class="filter-option ${APP.filters.year === y ? 'active' : ''}">
            <input type="radio" name="year" value="${y}" ${APP.filters.year === y ? 'checked' : ''}>
            <span>${y || 'جميع السنوات'}</span>
          </label>
        `).join('')}
      </div>
    </div>
  `;
  
  container.innerHTML = html;
}

function renderBrowseResults() {
  const container = document.getElementById('browse-results');
  const countEl = document.getElementById('results-count');
  if (!container) return;
  
  let filtered = [...DOCUMENTS_DATA];
  
  if (APP.filters.faculty) filtered = filtered.filter(d => d.faculty_id === APP.filters.faculty);
  if (APP.filters.specialization) filtered = filtered.filter(d => d.specialization_id === APP.filters.specialization);
  if (APP.filters.level) filtered = filtered.filter(d => d.level === APP.filters.level);
  if (APP.filters.docType) filtered = filtered.filter(d => d.doc_type === APP.filters.docType);
  if (APP.filters.year) filtered = filtered.filter(d => d.year === APP.filters.year);
  if (APP.filters.search) {
    const q = APP.filters.search.toLowerCase();
    filtered = filtered.filter(d =>
      d.title.toLowerCase().includes(q) ||
      d.abstract.toLowerCase().includes(q) ||
      d.author.toLowerCase().includes(q) ||
      (d.keywords || []).some(k => k.toLowerCase().includes(q))
    );
  }
  
  // Sort
  switch (APP.filters.sort) {
    case 'newest': filtered.sort((a, b) => b.year.localeCompare(a.year)); break;
    case 'downloads': filtered.sort((a, b) => b.downloads - a.downloads); break;
    case 'views': filtered.sort((a, b) => b.views - a.views); break;
  }
  
  if (countEl) countEl.textContent = filtered.length;
  
  if (filtered.length === 0) {
    container.innerHTML = `
      <div class="empty-state">
        <i class="fas fa-search"></i>
        <h3>لا توجد نتائج</h3>
        <p>لم يتم العثور على وثائق تطابق معايير البحث. حاول تغيير عوامل التصفية.</p>
        <button class="btn btn-primary" onclick="resetFilters()">إعادة تعيين الفلاتر</button>
      </div>
    `;
    return;
  }
  
  // Pagination
  const totalPages = Math.ceil(filtered.length / APP.perPage);
  const start = (APP.currentPage - 1) * APP.perPage;
  const paged = filtered.slice(start, start + APP.perPage);
  
  container.innerHTML = `
    <div class="documents-grid">
      ${paged.map(d => renderDocCard(d)).join('')}
    </div>
    ${totalPages > 1 ? renderPagination(totalPages) : ''}
  `;
}

function renderPagination(totalPages) {
  let html = '<div class="pagination">';
  
  if (APP.currentPage > 1) {
    html += `<button class="page-btn" onclick="goToPage(${APP.currentPage - 1})"><i class="fas fa-chevron-right"></i></button>`;
  }
  
  for (let i = 1; i <= totalPages; i++) {
    html += `<button class="page-btn ${i === APP.currentPage ? 'active' : ''}" onclick="goToPage(${i})">${i}</button>`;
  }
  
  if (APP.currentPage < totalPages) {
    html += `<button class="page-btn" onclick="goToPage(${APP.currentPage + 1})"><i class="fas fa-chevron-left"></i></button>`;
  }
  
  html += '</div>';
  return html;
}

function goToPage(page) {
  APP.currentPage = page;
  renderBrowseResults();
  window.scrollTo({ top: 300, behavior: 'smooth' });
}

function resetFilters() {
  APP.filters = { faculty: '', specialization: '', level: '', docType: '', year: '', sort: 'newest', search: '' };
  APP.currentPage = 1;
  renderBrowseFilters();
  renderBrowseResults();
  setupBrowseEvents();
}

function setupBrowseEvents() {
  const container = document.getElementById('browse-filters');
  if (!container) return;
  
  container.querySelectorAll('input[type="radio"]').forEach(input => {
    input.addEventListener('change', () => {
      const name = input.name;
      const value = input.value;
      
      if (name === 'faculty') {
        APP.filters.faculty = value;
        APP.filters.specialization = '';
      } else if (name === 'spec') {
        APP.filters.specialization = value;
      } else if (name === 'level') {
        APP.filters.level = value;
      } else if (name === 'docType') {
        APP.filters.docType = value;
      } else if (name === 'year') {
        APP.filters.year = value;
      }
      
      APP.currentPage = 1;
      renderBrowseFilters();
      renderBrowseResults();
      setupBrowseEvents();
    });
  });
  
  // Sort buttons
  document.querySelectorAll('.sort-btn').forEach(btn => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.sort-btn').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      APP.filters.sort = btn.dataset.sort;
      renderBrowseResults();
    });
  });
}

// ---- Search Page ----
function initSearchPage() {
  const params = new URLSearchParams(window.location.search);
  const query = params.get('q');
  if (query) {
    APP.filters.search = query;
    const input = document.getElementById('search-input');
    if (input) input.value = query;
  }
  
  renderBrowseFilters();
  renderBrowseResults();
  setupBrowseEvents();
  setupSearchEvents();
}

function setupSearchEvents() {
  const input = document.getElementById('search-input');
  const btn = document.getElementById('search-btn');
  
  if (input) {
    input.addEventListener('keypress', (e) => {
      if (e.key === 'Enter') performSearch();
    });
    
    input.addEventListener('input', debounce(() => {
      performSearch();
    }, 500));
  }
  
  if (btn) {
    btn.addEventListener('click', performSearch);
  }
}

function performSearch() {
  const input = document.getElementById('search-input');
  if (!input) return;
  APP.filters.search = input.value.trim();
  APP.currentPage = 1;
  renderBrowseResults();
}

function debounce(fn, delay) {
  let timer;
  return function(...args) {
    clearTimeout(timer);
    timer = setTimeout(() => fn.apply(this, args), delay);
  };
}

// ---- Document Detail Page ----
function initDocumentPage() {
  const params = new URLSearchParams(window.location.search);
  const docId = params.get('id');
  
  if (!docId) {
    window.location.href = 'browse.html';
    return;
  }
  
  const doc = DOCUMENTS_DATA.find(d => d.id === docId);
  if (!doc) {
    window.location.href = 'browse.html';
    return;
  }
  
  renderDocumentDetail(doc);
  renderSimilarDocs(doc);
}

function renderDocumentDetail(doc) {
  const faculty = getFacultyById(doc.faculty_id);
  const spec = getSpecById(doc.specialization_id);
  
  // Hero section
  const heroEl = document.getElementById('doc-hero');
  if (heroEl) {
    heroEl.innerHTML = `
      <div class="container">
        <div class="breadcrumb" style="color: rgba(255,255,255,0.7)">
          <a href="index.html" style="color: rgba(255,255,255,0.7)">الرئيسية</a>
          <span class="separator">/</span>
          <a href="browse.html" style="color: rgba(255,255,255,0.7)">تصفح</a>
          <span class="separator">/</span>
          ${faculty ? `<a href="browse.html?faculty=${faculty.id}" style="color: rgba(255,255,255,0.7)">${faculty.name_ar}</a><span class="separator">/</span>` : ''}
          <span class="current" style="color: var(--secondary-light)">${doc.doc_type}</span>
        </div>
        <div style="display: flex; gap: 12px; margin-bottom: 16px; flex-wrap: wrap;">
          <span class="doc-type-badge ${getDocTypeBadgeClass(doc.doc_type)}" style="background: rgba(255,255,255,0.2); color: white;">
            <i class="fas fa-file-alt"></i> ${doc.doc_type}
          </span>
          <span class="doc-level-badge" style="background: rgba(255,255,255,0.2); color: white;">${doc.level}</span>
          <span class="doc-level-badge" style="background: rgba(255,255,255,0.2); color: white;">${doc.year}</span>
        </div>
        <h1 style="color: white; font-size: 2rem; max-width: 800px; line-height: 1.5;">${doc.title}</h1>
      </div>
    `;
  }
  
  // Content
  const contentEl = document.getElementById('doc-content');
  if (contentEl) {
    contentEl.innerHTML = `
      <div class="card" style="margin-bottom: 24px;">
        <h3 style="margin-bottom: 16px; display: flex; align-items: center; gap: 10px;">
          <i class="fas fa-align-right text-primary-c"></i> الملخص
        </h3>
        <p style="line-height: 2; color: var(--text-secondary); font-size: 0.95rem;">${doc.abstract}</p>
      </div>
      
      <div class="card" style="margin-bottom: 24px;">
        <h3 style="margin-bottom: 16px; display: flex; align-items: center; gap: 10px;">
          <i class="fas fa-tags text-primary-c"></i> الكلمات المفتاحية
        </h3>
        <div class="doc-keywords" style="margin-bottom: 0;">
          ${(doc.keywords || []).map(k => `<span class="doc-keyword" style="padding: 6px 16px; font-size: 0.88rem;">${k}</span>`).join('')}
        </div>
      </div>
      
      <div class="card">
        <h3 style="margin-bottom: 16px; display: flex; align-items: center; gap: 10px;">
          <i class="fas fa-lightbulb text-secondary-c"></i> وثائق مشابهة
        </h3>
        <div id="similar-docs"></div>
      </div>
    `;
  }
  
  // Sidebar
  const sidebarEl = document.getElementById('doc-sidebar');
  if (sidebarEl) {
    sidebarEl.innerHTML = `
      <div class="doc-info-card" style="margin-bottom: 20px;">
        <div style="text-align: center; padding-bottom: 20px; border-bottom: 1px solid var(--border); margin-bottom: 16px;">
          <div style="width: 80px; height: 100px; background: linear-gradient(135deg, var(--primary), var(--primary-dark)); border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; color: white; font-size: 2rem;">
            <i class="fas fa-file-pdf"></i>
          </div>
          <a href="#" class="btn btn-primary btn-lg" style="width: 100%;" onclick="event.preventDefault(); showToast('سيتم تحميل الملف...')">
            <i class="fas fa-download"></i> تحميل PDF
          </a>
          <button class="btn btn-outline btn-lg" style="width: 100%; margin-top: 10px;" onclick="showToast('سيتم عرض الملف...')">
            <i class="fas fa-eye"></i> عرض الملف
          </button>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-user"></i></div>
          <div>
            <div class="doc-info-label">المؤلف</div>
            <div class="doc-info-value">${doc.author}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-user-tie"></i></div>
          <div>
            <div class="doc-info-label">المشرف</div>
            <div class="doc-info-value">${doc.supervisor}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-university"></i></div>
          <div>
            <div class="doc-info-label">الكلية</div>
            <div class="doc-info-value">${faculty ? faculty.name_ar : '-'}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-layer-group"></i></div>
          <div>
            <div class="doc-info-label">التخصص</div>
            <div class="doc-info-value">${spec ? spec.name_ar : '-'}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-graduation-cap"></i></div>
          <div>
            <div class="doc-info-label">المستوى</div>
            <div class="doc-info-value">${doc.level}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-language"></i></div>
          <div>
            <div class="doc-info-label">اللغة</div>
            <div class="doc-info-value">${doc.language}</div>
          </div>
        </div>
        
        <div class="doc-info-row">
          <div class="doc-info-icon"><i class="fas fa-file"></i></div>
          <div>
            <div class="doc-info-label">عدد الصفحات</div>
            <div class="doc-info-value">${doc.pages} صفحة</div>
          </div>
        </div>
      </div>
      
      <div class="doc-info-card">
        <h4 style="margin-bottom: 16px; font-size: 0.95rem;">إحصائيات</h4>
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px;">
          <div style="text-align: center; padding: 16px; background: var(--bg-main); border-radius: var(--radius-md);">
            <div style="font-size: 1.5rem; font-weight: 800; color: var(--primary);">${formatNumber(doc.views)}</div>
            <div style="font-size: 0.82rem; color: var(--text-muted);">مشاهدة</div>
          </div>
          <div style="text-align: center; padding: 16px; background: var(--bg-main); border-radius: var(--radius-md);">
            <div style="font-size: 1.5rem; font-weight: 800; color: var(--secondary);">${formatNumber(doc.downloads)}</div>
            <div style="font-size: 0.82rem; color: var(--text-muted);">تحميل</div>
          </div>
        </div>
      </div>
    `;
  }
}

function renderSimilarDocs(doc) {
  const container = document.getElementById('similar-docs');
  if (!container) return;
  
  const similar = DOCUMENTS_DATA
    .filter(d => d.id !== doc.id && (d.faculty_id === doc.faculty_id || d.specialization_id === doc.specialization_id))
    .slice(0, 3);
  
  if (similar.length === 0) {
    container.innerHTML = '<p class="text-muted">لا توجد وثائق مشابهة حالياً</p>';
    return;
  }
  
  container.innerHTML = similar.map(d => `
    <a href="document.html?id=${d.id}" style="display: flex; gap: 14px; padding: 14px; border-radius: var(--radius-md); transition: var(--transition); border: 1px solid var(--border); margin-bottom: 10px;" onmouseover="this.style.background='var(--bg-hover)'" onmouseout="this.style.background=''">
      <div style="width: 48px; height: 48px; border-radius: var(--radius-sm); background: rgba(46,125,111,0.1); display: flex; align-items: center; justify-content: center; flex-shrink: 0;">
        <i class="fas fa-file-alt" style="color: var(--primary);"></i>
      </div>
      <div>
        <h4 style="font-size: 0.9rem; font-weight: 600; margin-bottom: 4px; line-height: 1.4;">${d.title}</h4>
        <span style="font-size: 0.8rem; color: var(--text-muted);">${d.author} — ${d.year}</span>
      </div>
    </a>
  `).join('');
}

// ---- Login Page ----
function initLoginPage() {
  const form = document.getElementById('login-form');
  if (!form) return;
  
  form.addEventListener('submit', (e) => {
    e.preventDefault();
    const email = form.querySelector('[name="email"]').value;
    const password = form.querySelector('[name="password"]').value;
    
    const result = login(email, password);
    if (result.success) {
      showToast('تم تسجيل الدخول بنجاح');
      setTimeout(() => {
        if (result.user.role === 'مشرف' || result.user.role === 'مدير') {
          window.location.href = 'dashboard.html';
        } else {
          window.location.href = 'index.html';
        }
      }, 1000);
    } else {
      showToast(result.message, 'error');
    }
  });
}

// ---- Register Page ----
function initRegisterPage() {
  const form = document.getElementById('register-form');
  if (!form) return;
  
  // Populate faculty select
  const facSelect = form.querySelector('[name="faculty"]');
  if (facSelect) {
    FACULTIES_DATA.forEach(f => {
      facSelect.innerHTML += `<option value="${f.id}">${f.name_ar}</option>`;
    });
    
    facSelect.addEventListener('change', () => {
      const specSelect = form.querySelector('[name="specialization"]');
      if (specSelect) {
        const specs = getSpecsByFaculty(facSelect.value);
        specSelect.innerHTML = '<option value="">اختر التخصص</option>';
        specs.forEach(s => {
          specSelect.innerHTML += `<option value="${s.id}">${s.name_ar}</option>`;
        });
      }
    });
  }
  
  form.addEventListener('submit', (e) => {
    e.preventDefault();
    const name = form.querySelector('[name="fullname"]').value;
    const email = form.querySelector('[name="email"]').value;
    const password = form.querySelector('[name="password"]').value;
    
    if (!name || !email || !password) {
      showToast('يرجى ملء جميع الحقول المطلوبة', 'error');
      return;
    }
    
    showToast('تم إنشاء الحساب بنجاح! يتم تحويلك...');
    const newUser = { id: 'user-new', full_name: name, email, role: 'طالب' };
    APP.currentUser = newUser;
    localStorage.setItem('currentUser', JSON.stringify(newUser));
    
    setTimeout(() => { window.location.href = 'index.html'; }, 1500);
  });
}

// ---- Dashboard Page ----
function initDashboardPage() {
  if (!APP.currentUser || (APP.currentUser.role !== 'مشرف' && APP.currentUser.role !== 'مدير')) {
    window.location.href = 'login.html';
    return;
  }
  
  renderDashStats();
  renderDashDocuments();
  setupDashEvents();
}

function renderDashStats() {
  const container = document.getElementById('dash-stats');
  if (!container) return;
  
  const totalDocs = DOCUMENTS_DATA.length;
  const totalViews = DOCUMENTS_DATA.reduce((sum, d) => sum + d.views, 0);
  const totalDownloads = DOCUMENTS_DATA.reduce((sum, d) => sum + d.downloads, 0);
  
  container.innerHTML = `
    <div class="dash-stat-card">
      <div class="dash-stat-icon" style="background: rgba(46,125,111,0.1); color: var(--primary);"><i class="fas fa-file-alt"></i></div>
      <div class="dash-stat-info"><h3>${totalDocs}</h3><p>إجمالي الوثائق</p></div>
    </div>
    <div class="dash-stat-card">
      <div class="dash-stat-icon" style="background: rgba(184,134,11,0.1); color: var(--secondary);"><i class="fas fa-eye"></i></div>
      <div class="dash-stat-info"><h3>${formatNumber(totalViews)}</h3><p>إجمالي المشاهدات</p></div>
    </div>
    <div class="dash-stat-card">
      <div class="dash-stat-icon" style="background: rgba(72,187,120,0.1); color: var(--success);"><i class="fas fa-download"></i></div>
      <div class="dash-stat-info"><h3>${formatNumber(totalDownloads)}</h3><p>إجمالي التحميلات</p></div>
    </div>
    <div class="dash-stat-card">
      <div class="dash-stat-icon" style="background: rgba(66,153,225,0.1); color: var(--info);"><i class="fas fa-university"></i></div>
      <div class="dash-stat-info"><h3>${FACULTIES_DATA.length}</h3><p>الكليات</p></div>
    </div>
  `;
}

function renderDashDocuments() {
  const container = document.getElementById('dash-documents');
  if (!container) return;
  
  container.innerHTML = `
    <table class="data-table">
      <thead>
        <tr>
          <th>العنوان</th>
          <th>المؤلف</th>
          <th>الكلية</th>
          <th>النوع</th>
          <th>الحالة</th>
          <th>الإجراءات</th>
        </tr>
      </thead>
      <tbody>
        ${DOCUMENTS_DATA.map(d => {
          const faculty = getFacultyById(d.faculty_id);
          return `
            <tr>
              <td style="max-width: 250px;">
                <div style="font-weight: 600; display: -webkit-box; -webkit-line-clamp: 1; -webkit-box-orient: vertical; overflow: hidden;">${d.title}</div>
                <div style="font-size: 0.8rem; color: var(--text-muted);">${d.year}</div>
              </td>
              <td>${d.author}</td>
              <td><span style="font-size: 0.85rem;">${faculty ? faculty.name_ar : '-'}</span></td>
              <td><span class="badge ${getDocTypeBadgeClass(d.doc_type)}">${d.doc_type}</span></td>
              <td><span class="badge badge-success"><i class="fas fa-check"></i> ${d.status}</span></td>
              <td>
                <div style="display: flex; gap: 6px;">
                  <button class="btn btn-sm btn-ghost" title="عرض" onclick="window.open('document.html?id=${d.id}')"><i class="fas fa-eye"></i></button>
                  <button class="btn btn-sm btn-ghost" title="تعديل" onclick="showToast('سيتم فتح نافذة التعديل')"><i class="fas fa-edit"></i></button>
                  <button class="btn btn-sm btn-ghost" title="أرشفة" style="color: var(--warning);" onclick="showToast('تم أرشفة الوثيقة', 'warning')"><i class="fas fa-archive"></i></button>
                </div>
              </td>
            </tr>
          `;
        }).join('')}
      </tbody>
    </table>
  `;
}

function setupDashEvents() {
  // Dashboard nav
  document.querySelectorAll('.dash-nav-item').forEach(item => {
    item.addEventListener('click', () => {
      document.querySelectorAll('.dash-nav-item').forEach(i => i.classList.remove('active'));
      item.classList.add('active');
      
      const target = item.dataset.target;
      document.querySelectorAll('.dash-section').forEach(s => s.classList.remove('active'));
      const section = document.getElementById(target);
      if (section) section.classList.add('active');
    });
  });
}

// ---- Homepage Search ----
function homeSearch() {
  const input = document.getElementById('home-search');
  if (!input || !input.value.trim()) return;
  window.location.href = `search.html?q=${encodeURIComponent(input.value.trim())}`;
}

// Make functions globally available
window.goToPage = goToPage;
window.resetFilters = resetFilters;
window.homeSearch = homeSearch;
window.logout = logout;
window.showToast = showToast;
window.performSearch = performSearch;
