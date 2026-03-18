/* ============================================================================
   المستودع الرقمي الجامعي الذكي
   طبقة الوصول إلى قاعدة البيانات (Data Access Layer)
   ============================================================================
   يوفر هذا الملف واجهة موحدة للتعامل مع البيانات سواء من:
   - RESTful Table API (الوضع المتصل)
   - البيانات المضمنة في app.js (الوضع المحلي / الاحتياطي)
   
   الجداول المدعومة:
   - faculties     : الكليات
   - specializations: التخصصات  
   - documents     : الوثائق الأكاديمية
   - users         : المستخدمون
   ============================================================================ */

const DB = (function() {
    'use strict';

    // ---- التكوين ----
    const CONFIG = {
        API_BASE: 'tables',          // المسار الأساسي لـ RESTful API
        USE_API: true,               // استخدام API (يتراجع للبيانات المحلية عند الفشل)
        CACHE_TTL: 5 * 60 * 1000,   // مدة صلاحية الكاش: 5 دقائق
        DEFAULT_LIMIT: 100,          // الحد الافتراضي للاستعلام
        DEBUG: false                 // وضع التنقيح
    };

    // ---- ذاكرة التخزين المؤقت ----
    const cache = new Map();

    function getCacheKey(table, params) {
        return `${table}:${JSON.stringify(params || {})}`;
    }

    function getFromCache(key) {
        const entry = cache.get(key);
        if (!entry) return null;
        if (Date.now() - entry.timestamp > CONFIG.CACHE_TTL) {
            cache.delete(key);
            return null;
        }
        return entry.data;
    }

    function setCache(key, data) {
        cache.set(key, { data, timestamp: Date.now() });
    }

    function clearCache(table) {
        if (table) {
            for (const key of cache.keys()) {
                if (key.startsWith(`${table}:`)) cache.delete(key);
            }
        } else {
            cache.clear();
        }
    }

    // ---- طلبات HTTP ----
    async function apiRequest(method, url, body = null) {
        const options = {
            method,
            headers: { 'Content-Type': 'application/json' }
        };
        if (body) options.body = JSON.stringify(body);

        if (CONFIG.DEBUG) console.log(`[DB] ${method} ${url}`, body || '');

        const response = await fetch(url, options);
        
        if (!response.ok) {
            const error = new Error(`API Error: ${response.status} ${response.statusText}`);
            error.status = response.status;
            throw error;
        }

        if (response.status === 204) return null; // DELETE
        return response.json();
    }

    // ---- عمليات CRUD الأساسية ----

    /**
     * جلب جميع السجلات من جدول مع دعم الترقيم والبحث والترتيب
     * @param {string} table - اسم الجدول
     * @param {Object} params - معاملات الاستعلام
     * @param {number} params.page - رقم الصفحة (افتراضي: 1)
     * @param {number} params.limit - عدد السجلات (افتراضي: 100)
     * @param {string} params.search - كلمة البحث
     * @param {string} params.sort - حقل الترتيب
     * @returns {Promise<{data: Array, total: number, page: number, limit: number}>}
     */
    async function getAll(table, params = {}) {
        const cacheKey = getCacheKey(table, params);
        const cached = getFromCache(cacheKey);
        if (cached) return cached;

        if (CONFIG.USE_API) {
            try {
                const queryParams = new URLSearchParams();
                if (params.page) queryParams.set('page', params.page);
                if (params.limit) queryParams.set('limit', params.limit || CONFIG.DEFAULT_LIMIT);
                if (params.search) queryParams.set('search', params.search);
                if (params.sort) queryParams.set('sort', params.sort);

                const url = `${CONFIG.API_BASE}/${table}?${queryParams.toString()}`;
                const result = await apiRequest('GET', url);
                setCache(cacheKey, result);
                return result;
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] API fallback for ${table}:`, err.message);
                return getFallbackData(table, params);
            }
        }
        return getFallbackData(table, params);
    }

    /**
     * جلب سجل واحد بالمعرف
     * @param {string} table - اسم الجدول
     * @param {string} id - معرف السجل
     * @returns {Promise<Object>}
     */
    async function getById(table, id) {
        const cacheKey = getCacheKey(table, { id });
        const cached = getFromCache(cacheKey);
        if (cached) return cached;

        if (CONFIG.USE_API) {
            try {
                const result = await apiRequest('GET', `${CONFIG.API_BASE}/${table}/${id}`);
                setCache(cacheKey, result);
                return result;
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] API fallback for ${table}/${id}:`, err.message);
                return getFallbackRecord(table, id);
            }
        }
        return getFallbackRecord(table, id);
    }

    /**
     * إنشاء سجل جديد
     * @param {string} table - اسم الجدول
     * @param {Object} data - بيانات السجل
     * @returns {Promise<Object>}
     */
    async function create(table, data) {
        clearCache(table);
        
        if (CONFIG.USE_API) {
            try {
                return await apiRequest('POST', `${CONFIG.API_BASE}/${table}`, data);
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] Create fallback for ${table}:`, err.message);
                return createLocal(table, data);
            }
        }
        return createLocal(table, data);
    }

    /**
     * تحديث سجل كامل
     * @param {string} table - اسم الجدول
     * @param {string} id - معرف السجل
     * @param {Object} data - البيانات الجديدة (كاملة)
     * @returns {Promise<Object>}
     */
    async function update(table, id, data) {
        clearCache(table);

        if (CONFIG.USE_API) {
            try {
                return await apiRequest('PUT', `${CONFIG.API_BASE}/${table}/${id}`, data);
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] Update fallback for ${table}/${id}:`, err.message);
                return updateLocal(table, id, data);
            }
        }
        return updateLocal(table, id, data);
    }

    /**
     * تحديث جزئي لسجل
     * @param {string} table - اسم الجدول
     * @param {string} id - معرف السجل
     * @param {Object} data - الحقول المراد تحديثها فقط
     * @returns {Promise<Object>}
     */
    async function patch(table, id, data) {
        clearCache(table);

        if (CONFIG.USE_API) {
            try {
                return await apiRequest('PATCH', `${CONFIG.API_BASE}/${table}/${id}`, data);
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] Patch fallback for ${table}/${id}:`, err.message);
                return updateLocal(table, id, data, true);
            }
        }
        return updateLocal(table, id, data, true);
    }

    /**
     * حذف سجل
     * @param {string} table - اسم الجدول
     * @param {string} id - معرف السجل
     * @returns {Promise<void>}
     */
    async function remove(table, id) {
        clearCache(table);

        if (CONFIG.USE_API) {
            try {
                await apiRequest('DELETE', `${CONFIG.API_BASE}/${table}/${id}`);
                return true;
            } catch (err) {
                if (CONFIG.DEBUG) console.warn(`[DB] Delete fallback for ${table}/${id}:`, err.message);
                return removeLocal(table, id);
            }
        }
        return removeLocal(table, id);
    }

    // ---- عمليات الكليات ----
    const Faculties = {
        async getAll() {
            const result = await getAll('faculties', { limit: 50 });
            return result.data || result;
        },
        async getById(id) {
            return getById('faculties', id);
        },
        async create(data) {
            return create('faculties', data);
        },
        async update(id, data) {
            return update('faculties', id, data);
        },
        async delete(id) {
            return remove('faculties', id);
        },
        async getWithStats() {
            const faculties = await this.getAll();
            const docs = await Documents.getAll();
            const docsData = docs.data || docs;
            
            return (Array.isArray(faculties) ? faculties : []).map(f => ({
                ...f,
                doc_count: docsData.filter(d => d.faculty_id === f.id).length,
                specializations: (typeof SPECIALIZATIONS_DATA !== 'undefined' ? SPECIALIZATIONS_DATA : [])
                    .filter(s => s.faculty_id === f.id)
            }));
        }
    };

    // ---- عمليات التخصصات ----
    const Specializations = {
        async getAll() {
            const result = await getAll('specializations', { limit: 100 });
            return result.data || result;
        },
        async getByFaculty(facultyId) {
            const all = await this.getAll();
            return (Array.isArray(all) ? all : []).filter(s => s.faculty_id === facultyId);
        },
        async getById(id) {
            return getById('specializations', id);
        },
        async create(data) {
            return create('specializations', data);
        },
        async update(id, data) {
            return update('specializations', id, data);
        },
        async delete(id) {
            return remove('specializations', id);
        }
    };

    // ---- عمليات الوثائق ----
    const Documents = {
        async getAll(params = {}) {
            return getAll('documents', { limit: 200, ...params });
        },
        async getById(id) {
            return getById('documents', id);
        },
        async create(data) {
            return create('documents', {
                ...data,
                status: data.status || 'مسودة',
                downloads: 0,
                views: 0,
                university: data.university || 'جامعة الشهيد حمه لخضر - الوادي'
            });
        },
        async update(id, data) {
            return update('documents', id, data);
        },
        async patch(id, data) {
            return patch('documents', id, data);
        },
        async delete(id) {
            return remove('documents', id);
        },

        /**
         * بحث متقدم بفلاتر متعددة
         */
        async search(filters = {}) {
            const result = await this.getAll();
            let docs = result.data || result;
            if (!Array.isArray(docs)) docs = [];

            // تطبيق الفلاتر
            if (filters.faculty) docs = docs.filter(d => d.faculty_id === filters.faculty);
            if (filters.specialization) docs = docs.filter(d => d.specialization_id === filters.specialization);
            if (filters.level) docs = docs.filter(d => d.level === filters.level);
            if (filters.docType) docs = docs.filter(d => d.doc_type === filters.docType);
            if (filters.year) docs = docs.filter(d => d.year === filters.year);
            if (filters.language) docs = docs.filter(d => d.language === filters.language);
            if (filters.status) docs = docs.filter(d => d.status === filters.status);

            // البحث النصي
            if (filters.search) {
                const q = filters.search.toLowerCase();
                docs = docs.filter(d =>
                    (d.title && d.title.toLowerCase().includes(q)) ||
                    (d.abstract && d.abstract.toLowerCase().includes(q)) ||
                    (d.author && d.author.toLowerCase().includes(q)) ||
                    (d.supervisor && d.supervisor.toLowerCase().includes(q)) ||
                    (Array.isArray(d.keywords) && d.keywords.some(k => k.toLowerCase().includes(q)))
                );
            }

            // الترتيب
            switch (filters.sort) {
                case 'newest':
                    docs.sort((a, b) => (b.year || '').localeCompare(a.year || ''));
                    break;
                case 'oldest':
                    docs.sort((a, b) => (a.year || '').localeCompare(b.year || ''));
                    break;
                case 'downloads':
                    docs.sort((a, b) => (b.downloads || 0) - (a.downloads || 0));
                    break;
                case 'views':
                    docs.sort((a, b) => (b.views || 0) - (a.views || 0));
                    break;
                case 'title':
                    docs.sort((a, b) => (a.title || '').localeCompare(b.title || ''));
                    break;
                default:
                    docs.sort((a, b) => (b.year || '').localeCompare(a.year || ''));
            }

            // الترقيم
            const page = filters.page || 1;
            const limit = filters.limit || 9;
            const total = docs.length;
            const start = (page - 1) * limit;
            const paged = docs.slice(start, start + limit);

            return {
                data: paged,
                total,
                page,
                limit,
                totalPages: Math.ceil(total / limit)
            };
        },

        /**
         * جلب وثائق مشابهة
         */
        async getSimilar(docId, limit = 3) {
            const doc = await this.getById(docId);
            if (!doc) return [];
            
            const result = await this.getAll();
            let docs = result.data || result;
            if (!Array.isArray(docs)) docs = [];

            return docs
                .filter(d => d.id !== docId && (
                    d.faculty_id === doc.faculty_id ||
                    d.specialization_id === doc.specialization_id
                ))
                .slice(0, limit);
        },

        /**
         * زيادة عداد المشاهدات
         */
        async incrementViews(docId) {
            try {
                const doc = await this.getById(docId);
                if (doc) {
                    await this.patch(docId, { views: (doc.views || 0) + 1 });
                }
            } catch (err) {
                if (CONFIG.DEBUG) console.warn('[DB] incrementViews error:', err);
            }
        },

        /**
         * زيادة عداد التحميلات
         */
        async incrementDownloads(docId) {
            try {
                const doc = await this.getById(docId);
                if (doc) {
                    await this.patch(docId, { downloads: (doc.downloads || 0) + 1 });
                }
            } catch (err) {
                if (CONFIG.DEBUG) console.warn('[DB] incrementDownloads error:', err);
            }
        },

        /**
         * الحصول على إحصائيات عامة
         */
        async getStats() {
            const result = await this.getAll();
            const docs = result.data || result;
            if (!Array.isArray(docs)) return { total: 0, views: 0, downloads: 0, byType: {}, byLevel: {} };

            return {
                total: docs.length,
                views: docs.reduce((sum, d) => sum + (d.views || 0), 0),
                downloads: docs.reduce((sum, d) => sum + (d.downloads || 0), 0),
                byType: docs.reduce((acc, d) => {
                    acc[d.doc_type] = (acc[d.doc_type] || 0) + 1;
                    return acc;
                }, {}),
                byLevel: docs.reduce((acc, d) => {
                    acc[d.level] = (acc[d.level] || 0) + 1;
                    return acc;
                }, {}),
                byFaculty: docs.reduce((acc, d) => {
                    acc[d.faculty_id] = (acc[d.faculty_id] || 0) + 1;
                    return acc;
                }, {}),
                byYear: docs.reduce((acc, d) => {
                    acc[d.year] = (acc[d.year] || 0) + 1;
                    return acc;
                }, {})
            };
        }
    };

    // ---- عمليات المستخدمين ----
    const Users = {
        async getAll() {
            const result = await getAll('users', { limit: 200 });
            return result.data || result;
        },
        async getById(id) {
            return getById('users', id);
        },
        async getByEmail(email) {
            const users = await this.getAll();
            return (Array.isArray(users) ? users : []).find(u => u.email === email);
        },
        async create(data) {
            return create('users', {
                ...data,
                role: data.role || 'student',
                is_active: true
            });
        },
        async update(id, data) {
            return update('users', id, data);
        },
        async delete(id) {
            return remove('users', id);
        },

        /**
         * محاكاة تسجيل الدخول (للاستخدام مع البيانات المحلية)
         */
        async authenticate(email, password) {
            // في بيئة الإنتاج، يجب التحقق من كلمة المرور على الخادم
            const demoUsers = [
                { id: 'user-001', full_name: 'المدير العام', email: 'admin@univ-eloued.dz', password: 'admin123', role: 'مدير' },
                { id: 'user-003', full_name: 'د. أحمد بوزيد', email: 'supervisor@univ-eloued.dz', password: 'super123', role: 'مشرف' },
                { id: 'user-020', full_name: 'محمد بن علي', email: 'student@univ-eloued.dz', password: 'student123', role: 'طالب' }
            ];
            
            const user = demoUsers.find(u => u.email === email && u.password === password);
            if (user) {
                const { password: _, ...safeUser } = user;
                return { success: true, user: safeUser };
            }
            return { success: false, message: 'البريد الإلكتروني أو كلمة المرور غير صحيحة' };
        }
    };

    // ---- البيانات الاحتياطية (Fallback) ----
    function getFallbackData(table, params = {}) {
        let data = [];
        switch (table) {
            case 'faculties':
                data = typeof FACULTIES_DATA !== 'undefined' ? [...FACULTIES_DATA] : [];
                break;
            case 'specializations':
                data = typeof SPECIALIZATIONS_DATA !== 'undefined' ? [...SPECIALIZATIONS_DATA] : [];
                break;
            case 'documents':
                data = typeof DOCUMENTS_DATA !== 'undefined' ? [...DOCUMENTS_DATA] : [];
                break;
            case 'users':
                data = [];
                break;
        }

        // تطبيق البحث
        if (params.search) {
            const q = params.search.toLowerCase();
            data = data.filter(item => 
                Object.values(item).some(v => 
                    typeof v === 'string' && v.toLowerCase().includes(q)
                )
            );
        }

        // ترقيم
        const page = params.page || 1;
        const limit = params.limit || CONFIG.DEFAULT_LIMIT;
        const total = data.length;
        const start = (page - 1) * limit;

        return {
            data: data.slice(start, start + limit),
            total,
            page,
            limit,
            table
        };
    }

    function getFallbackRecord(table, id) {
        const result = getFallbackData(table, { limit: 9999 });
        return (result.data || []).find(item => item.id === id) || null;
    }

    function createLocal(table, data) {
        const id = data.id || `${table.slice(0, 3)}-${Date.now()}`;
        const record = { ...data, id, created_at: Date.now(), updated_at: Date.now() };
        
        // إضافة إلى البيانات المضمنة
        switch (table) {
            case 'faculties':
                if (typeof FACULTIES_DATA !== 'undefined') FACULTIES_DATA.push(record);
                break;
            case 'specializations':
                if (typeof SPECIALIZATIONS_DATA !== 'undefined') SPECIALIZATIONS_DATA.push(record);
                break;
            case 'documents':
                if (typeof DOCUMENTS_DATA !== 'undefined') DOCUMENTS_DATA.push(record);
                break;
        }
        return record;
    }

    function updateLocal(table, id, data, partial = false) {
        let dataArray;
        switch (table) {
            case 'faculties': dataArray = typeof FACULTIES_DATA !== 'undefined' ? FACULTIES_DATA : []; break;
            case 'specializations': dataArray = typeof SPECIALIZATIONS_DATA !== 'undefined' ? SPECIALIZATIONS_DATA : []; break;
            case 'documents': dataArray = typeof DOCUMENTS_DATA !== 'undefined' ? DOCUMENTS_DATA : []; break;
            default: return null;
        }

        const idx = dataArray.findIndex(item => item.id === id);
        if (idx === -1) return null;

        if (partial) {
            Object.assign(dataArray[idx], data, { updated_at: Date.now() });
        } else {
            dataArray[idx] = { ...data, id, updated_at: Date.now() };
        }
        return dataArray[idx];
    }

    function removeLocal(table, id) {
        let dataArray;
        switch (table) {
            case 'faculties': dataArray = typeof FACULTIES_DATA !== 'undefined' ? FACULTIES_DATA : []; break;
            case 'specializations': dataArray = typeof SPECIALIZATIONS_DATA !== 'undefined' ? SPECIALIZATIONS_DATA : []; break;
            case 'documents': dataArray = typeof DOCUMENTS_DATA !== 'undefined' ? DOCUMENTS_DATA : []; break;
            default: return false;
        }

        const idx = dataArray.findIndex(item => item.id === id);
        if (idx === -1) return false;
        dataArray.splice(idx, 1);
        return true;
    }

    // ---- الواجهة العامة ----
    return {
        // الإعدادات
        config: CONFIG,
        clearCache,

        // CRUD العام
        getAll,
        getById,
        create,
        update,
        patch,
        remove,

        // الموديلات المتخصصة
        Faculties,
        Specializations,
        Documents,
        Users,

        // أدوات مساعدة
        utils: {
            generateId: (prefix = 'id') => `${prefix}-${Date.now()}-${Math.random().toString(36).substr(2, 6)}`,
            formatDate: (timestamp) => {
                if (!timestamp) return '-';
                const d = new Date(timestamp);
                return d.toLocaleDateString('ar-DZ', { year: 'numeric', month: 'long', day: 'numeric' });
            },
            formatNumber: (num) => {
                if (!num) return '0';
                if (num >= 1000000) return (num / 1000000).toFixed(1) + 'M';
                if (num >= 1000) return (num / 1000).toFixed(1) + 'K';
                return num.toString();
            }
        }
    };
})();

// تصدير عام
window.DB = DB;
