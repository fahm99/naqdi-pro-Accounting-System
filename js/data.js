/* ===== نقدي برو - Data Management Layer ===== */
const DB = {
  init() {
    if (!localStorage.getItem('np_init')) {
      const seedData = {
        users: [
          { id: 1, name: 'أحمد المحمد', email: 'a.almohammad@naqdi.pro', role: 'مدير النظام', roleKey: 'admin', status: 'نشط', joined: '2024-01-01', avatar: null, phone: '0501234567' },
          { id: 2, name: 'ليلى حسن', email: 'l.hassan@naqdi.pro', role: 'محاسب مبيعات', roleKey: 'accountant', status: 'نشط', joined: '2024-02-05', avatar: null, phone: '0502345678' },
          { id: 3, name: 'كريم محمود', email: 'k.mahmoud@naqdi.pro', role: 'أمين مستودع', roleKey: 'warehouse', status: 'غير نشط', joined: '2024-02-20', avatar: null, phone: '0503456789' },
          { id: 4, name: 'سارة خالد', email: 's.khaled@naqdi.pro', role: 'مدير نظام', roleKey: 'admin', status: 'نشط', joined: '2024-03-01', avatar: null, phone: '0504567890' },
        ],
        customers: [
          { id: 1, type: 'customer', name: 'مؤسسة علي عمر للتجارة', contact: '0501234567', email: 'ali.omar@trade.sa', cr: '1010223344', balance: 45000, lastTx: 'فاتورة مبيعات #442', lastTxDate: '2023-10-12', status: 'نشط' },
          { id: 2, type: 'customer', name: 'سارة راشد (عميل نقدي)', contact: '0555444333', email: 's.rashid@email.com', cr: '', balance: 0, lastTx: 'سند قبض #92', lastTxDate: '2023-10-01', status: 'غير نشط' },
          { id: 3, type: 'supplier', name: 'شركة توريد الخليج المحدودة', contact: '0112233445', email: 'info@gulfsupply.com', cr: '4030556677', balance: -12500, lastTx: 'فاتورة شراء #881', lastTxDate: '2023-10-05', status: 'نشط' },
        ],
        products: [
          { id: 1, name: 'ساعة ذكية برو', sku: 'SW-9920-BK', category: 'إلكترونيات', price: 850, qty: 124, status: 'متوفر' },
          { id: 2, name: 'سماعات لاسلكية H1', sku: 'AU-7733-WH', category: 'إكسسوارات', price: 420, qty: 5, status: 'منخفض' },
          { id: 3, name: 'ساعة كلاسيك جلد', sku: 'WA-1102-BR', category: 'ساعات', price: 1200, qty: 42, status: 'متوفر' },
          { id: 4, name: 'كاميرا فورية مودرن', sku: 'CM-5560-BK', category: 'إلكترونيات', price: 550, qty: 0, status: 'غير متوفر' },
          { id: 5, name: 'سماعات استوديو برو', sku: 'AU-9911-SL', category: 'إكسسوارات', price: 1450, qty: 15, status: 'متوفر' },
        ],
        sales: [
          { id: 1, inv: 'INV-2024-001', date: '2024-05-20', customer: 'مؤسسة الحلول التقنية', amount: 4250, status: 'مدفوعة' },
          { id: 2, inv: 'INV-2024-002', date: '2024-05-20', customer: 'شركة الأمل التجارية', amount: 1890.50, status: 'مدفوعة جزئياً' },
          { id: 3, inv: 'INV-2024-003', date: '2024-05-19', customer: 'أحمد محمد الغامدي', amount: 750, status: 'غير مدفوعة' },
          { id: 4, inv: 'INV-2024-004', date: '2024-05-18', customer: 'مكتبة النور الحديثة', amount: 12600, status: 'مدفوعة' },
          { id: 5, inv: 'INV-2024-005', date: '2024-05-18', customer: 'خالد عبدالله الراشد', amount: 2300, status: 'غير مدفوعة' },
        ],
        purchases: [
          { id: 1, inv: 'INV-98234', supplier: 'شركة الحلول التقنية المتقدمة', date: '2023-10-24', amount: 15000, status: 'مدفوع' },
          { id: 2, inv: 'INV-98235', supplier: 'مصنع الأمل للحديد والصلب', date: '2023-10-22', amount: 245600, status: 'آجل' },
          { id: 3, inv: 'INV-98236', supplier: 'مؤسسة توريدات الخليج', date: '2023-10-20', amount: 8450, status: 'مرتجع' },
          { id: 4, inv: 'INV-98237', supplier: 'شركة الوفاء للخدمات اللوجستية', date: '2023-10-19', amount: 12000, status: 'مدفوع' },
          { id: 5, inv: 'INV-98238', supplier: 'مكتبة النور المركزية', date: '2023-10-18', amount: 3200, status: 'مدفوع' },
        ],
        bonds: [
          { id: 1, num: '#RV-8829', type: 'قبض', party: 'شركة الخليج للتوريدات', amount: 45000, date: '2023-10-24', desc: 'دفعة مقدمة لعقد الاستشارات السنوي' },
          { id: 2, num: '#PV-9901', type: 'صرف', party: 'مؤسسة الحلول الرقمية', amount: 12500, date: '2023-10-22', desc: 'تجديد تراخيص البرامج السحابية' },
          { id: 3, num: '#RV-8830', type: 'قبض', party: 'فهد السليمان', amount: 150000, date: '2023-10-20', desc: 'إيداع رأسمال إضافي' },
          { id: 4, num: '#PV-9902', type: 'صرف', party: 'هيئة الزكاة والضريبة', amount: 8450, date: '2023-10-18', desc: 'سداد ضريبة القيمة المضافة' },
          { id: 5, num: '#RV-8831', type: 'قبض', party: 'مجمع الروابي السكني', amount: 32000, date: '2023-10-15', desc: 'تحصيل إيرادات إيجارية' },
        ],
        transfers: [
          { id: 1, num: '#TR-98421', date: '2023-10-12', source: 'جدة المركزي', dest: 'فرع العليا - الرياض', items: '8 أصناف (240 وحدة)', status: 'مكتمل' },
          { id: 2, num: '#TR-98422', date: '2023-10-12', source: 'مستودع الدمام', dest: 'مستودع التوزيع - الخبر', items: '12 صنف (500 وحدة)', status: 'قيد النقل' },
          { id: 3, num: '#TR-98425', date: '2023-10-11', source: 'الرياض - حي الملز', dest: 'مستودع مكة', items: '3 أصناف (15 وحدة)', status: 'قيد المراجعة' },
          { id: 4, num: '#TR-98429', date: '2023-10-11', source: 'جدة المركزي', dest: 'مستودع المنطقة الجنوبية', items: '25 صنف (1200 وحدة)', status: 'مكتمل' },
          { id: 5, num: '#TR-98432', date: '2023-10-10', source: 'مستودع الخبر', dest: 'جدة - المنطقة الصناعية', items: '5 أصناف (100 وحدة)', status: 'ملغي' },
        ],
        damaged: [
          { id: 1, report: '#TR-8821', product: 'شاشات عرض OLED 55"', cause: 'كسر ناتج عن الشحن', qty: 12, value: 42000, date: '2024-05-24', status: 'تم التحقق' },
          { id: 2, report: '#TR-8819', product: 'مبردات صناعية XP-100', cause: 'عطل كهربائي جسيم', qty: 2, value: 85500, date: '2024-05-22', status: 'قيد المراجعة' },
          { id: 3, report: '#TR-8815', product: 'أثاث مكتبي - طقم تنفيذي', cause: 'رطوبة عالية (مخزن B)', qty: 15, value: 12750, date: '2024-05-18', status: 'تم التحقق' },
          { id: 4, report: '#TR-8812', product: 'مواد تغليف أولية', cause: 'انتهاء الصلاحية', qty: 1075, value: 5030, date: '2024-05-15', status: 'تم التحقق' },
        ],
        expenses: [
          { id: 1, desc: 'فواتير كهرباء ومياه', category: 'خدمات', amount: 12400, date: '2024-05-01', status: 'مدفوع' },
          { id: 2, desc: 'صيانة مكيفات', category: 'صيانة', amount: 3200, date: '2024-05-05', status: 'مدفوع' },
          { id: 3, desc: 'قرطاسية ومستلزمات مكتب', category: 'إدارية', amount: 1580, date: '2024-05-10', status: 'معلق' },
          { id: 4, desc: 'إيجار المستودع', category: 'إيجارات', amount: 25000, date: '2024-05-01', status: 'مدفوع' },
        ],
        accounts: [
          { code: '110101', name: 'الصندوق - المركز الرئيسي', opening: 50000, debit: 12500, credit: 8000, closing: 54500 },
          { code: '110201', name: 'بنك الرياض - جاري', opening: 245000, debit: 85000, credit: 32100, closing: 297900 },
          { code: '120101', name: 'العملاء التجاريون', opening: 112000, debit: 45000, credit: 55000, closing: 102000 },
          { code: '210101', name: 'الموردون', opening: 0, debit: 20000, credit: 45000, closing: -25000 },
          { code: '310101', name: 'رأس المال المدفوع', opening: 500000, debit: 0, credit: 0, closing: 500000 },
        ],
        journal: [
          { id: 1, date: '2024-05-20', desc: 'قيد مبيعات رقم 442', debit: 4250, credit: 4250, account: '110101 - الصندوق' },
          { id: 2, date: '2024-05-19', desc: 'قيد مشتريات رقم 98234', debit: 15000, credit: 15000, account: '210101 - الموردون' },
        ]
      };
      localStorage.setItem('np_data', JSON.stringify(seedData));
      localStorage.setItem('np_init', 'true');
    }
    return this;
  },

  get() { return JSON.parse(localStorage.getItem('np_data')) || {}; },
  save(data) { localStorage.setItem('np_data', JSON.stringify(data)); },

  collection(name) {
    const data = this.get();
    return {
      all: () => data[name] || [],
      find: (id) => (data[name] || []).find(i => i.id === id),
      add: (item) => { const c = data[name] || []; item.id = Date.now(); c.push(item); data[name] = c; DB.save(data); return item; },
      update: (id, updates) => { const c = data[name] || []; const idx = c.findIndex(i => i.id === id); if (idx > -1) { c[idx] = { ...c[idx], ...updates }; data[name] = c; DB.save(data); return c[idx]; } return null; },
      delete: (id) => { const c = data[name] || []; data[name] = c.filter(i => i.id !== id); DB.save(data); },
      count: () => (data[name] || []).length,
      where: (fn) => (data[name] || []).filter(fn),
    };
  },

  reset() { localStorage.removeItem('np_data'); localStorage.removeItem('np_init'); this.init(); },

  getStats() {
    const d = this.get();
    return {
      totalUsers: (d.users || []).length,
      activeUsers: (d.users || []).filter(u => u.status === 'نشط').length,
      totalProducts: (d.products || []).length,
      lowStock: (d.products || []).filter(p => p.status === 'منخفض' || p.qty <= 10).length,
      totalSales: (d.sales || []).reduce((s, i) => s + i.amount, 0),
      totalPurchases: (d.purchases || []).reduce((s, i) => s + i.amount, 0),
      totalBonds: (d.bonds || []).length,
      pendingTransfers: (d.transfers || []).filter(t => t.status !== 'مكتمل' && t.status !== 'ملغي').length,
      totalDamagedValue: (d.damaged || []).reduce((s, i) => s + i.value, 0),
      totalExpenses: (d.expenses || []).reduce((s, i) => s + i.amount, 0),
      totalCustomers: (d.customers || []).filter(c => c.type === 'customer').length,
      totalSuppliers: (d.customers || []).filter(c => c.type === 'supplier').length,
    };
  }
};
