/* ===== نقدي برو - Application Core ===== */

// Auth System
const Auth = {
  init() {
    if (!localStorage.getItem('np_auth')) {
      localStorage.setItem('np_auth', JSON.stringify({
        accounts: [
          { username: 'admin', password: 'admin123', name: 'أحمد المحمد', role: 'مدير النظام', roleKey: 'admin' },
          { username: 'accountant', password: 'acc123', name: 'ليلى حسن', role: 'محاسب', roleKey: 'accountant' },
          { username: 'warehouse', password: 'wh123', name: 'كريم محمود', role: 'أمين مستودع', roleKey: 'warehouse' },
          { username: 'viewer', password: 'view123', name: 'سارة خالد', role: 'مشاهد', roleKey: 'viewer' },
        ],
        currentUser: null
      }));
    }
  },

  getAccounts() { return JSON.parse(localStorage.getItem('np_auth')).accounts; },
  getCurrentUser() { return JSON.parse(localStorage.getItem('np_auth')).currentUser; },
  saveAccounts(accounts) { const a = JSON.parse(localStorage.getItem('np_auth')); a.accounts = accounts; localStorage.setItem('np_auth', JSON.stringify(a)); },
  saveCurrentUser(user) { const a = JSON.parse(localStorage.getItem('np_auth')); a.currentUser = user; localStorage.setItem('np_auth', JSON.stringify(a)); },

  login(username, password) {
    const accts = this.getAccounts();
    const user = accts.find(u => u.username === username && u.password === password);
    if (user) {
      this.saveCurrentUser({ ...user, password: undefined });
      localStorage.setItem('np_session', JSON.stringify({ ...user, password: undefined }));
      return { success: true, user };
    }
    return { success: false, message: 'اسم المستخدم أو كلمة المرور غير صحيحة' };
  },

  logout() {
    localStorage.removeItem('np_session');
    this.saveCurrentUser(null);
    window.location.href = 'index.html';
  },

  isLoggedIn() {
    const user = this.getCurrentUser() || JSON.parse(localStorage.getItem('np_session'));
    if (user) { this.saveCurrentUser(user); return true; }
    return false;
  },

  checkAuth() {
    if (!this.isLoggedIn() && !window.location.pathname.endsWith('index.html')) {
      window.location.href = 'index.html';
    }
  },

  hasAccess(page) {
    const user = this.getCurrentUser();
    if (!user) return false;
    if (user.roleKey === 'admin') return true;
    const permissions = {
      accountant: ['dashboard', 'sales', 'purchases', 'bonds', 'accounts', 'general-accounts', 'reports', 'customers', 'expenses'],
      warehouse: ['dashboard', 'products', 'transfers', 'damaged'],
      viewer: ['dashboard', 'reports'],
    };
    return (permissions[user.roleKey] || []).includes(page);
  }
};

// Navigation System
const Nav = {
  items: [
    { page: 'dashboard', icon: 'dashboard', label: 'لوحة التحكم' },
    { page: 'users', icon: 'group', label: 'المستخدمين' },
    { page: 'customers', icon: 'groups', label: 'العملاء والموردين' },
    { page: 'products', icon: 'inventory_2', label: 'المنتجات' },
    { page: 'purchases', icon: 'shopping_cart', label: 'المشتريات' },
    { page: 'sales', icon: 'sell', label: 'المبيعات' },
    { page: 'bonds', icon: 'receipt_long', label: 'السندات' },
    { page: 'transfers', icon: 'sync_alt', label: 'التحويلات المخزنية' },
    { page: 'damaged', icon: 'delete_sweep', label: 'المخزون التالف' },
    { page: 'expenses', icon: 'payments', label: 'المصاريف' },
    { page: 'accounts', icon: 'account_balance', label: 'شجرة الحسابات' },
    { page: 'general-accounts', icon: 'account_balance_wallet', label: 'الحسابات العامة' },
    { page: 'reports', icon: 'assessment', label: 'التقارير' },
    { page: 'zakat', icon: 'account_balance_wallet', label: 'الزكاة والدخل' },
    { page: 'settings', icon: 'settings', label: 'الإعدادات' },
  ],

  render(currentPage) {
    const user = Auth.getCurrentUser();
    let html = '<aside class="sidebar no-scrollbar">';
    html += '<div class="sidebar-brand"><h1>نقدي برو</h1><p>نظام الإدارة المالية</p></div>';
    html += '<nav class="sidebar-nav">';
    this.items.forEach(item => {
      if (user && !Auth.hasAccess(item.page)) return;
      const active = currentPage === item.page ? 'active' : '';
      html += `<a href="${item.page}.html" class="${active}"><span class="material-symbols-outlined" data-icon="${item.icon}">${item.icon}</span>${item.label}</a>`;
    });
    html += '</nav>';
    html += '<div class="sidebar-footer">';
    html += '<button onclick="Auth.logout()" class="btn-primary w-full flex items-center justify-center gap-2" style="background:var(--primary-fixed);color:var(--on-primary-fixed);padding:12px;">';
    html += '<span class="material-symbols-outlined">logout</span> تسجيل الخروج</button>';
    html += '</div></aside>';
    return html;
  }
};

// Shared UI Components
const UI = {
  toast(message, type = 'success') {
    let container = document.querySelector('.toast-container');
    if (!container) {
      container = document.createElement('div');
      container.className = 'toast-container';
      document.body.appendChild(container);
    }
    const el = document.createElement('div');
    el.className = `toast ${type}`;
    el.textContent = message;
    container.appendChild(el);
    setTimeout(() => { el.style.opacity = '0'; el.style.transition = 'opacity 0.3s'; setTimeout(() => el.remove(), 300); }, 3000);
  },

  modal(title, bodyHtml, onConfirm, confirmText = 'تأكيد', showCancel = true) {
    const overlay = document.createElement('div');
    overlay.className = 'modal-overlay open';
    overlay.innerHTML = `
      <div class="modal-content">
        <div class="modal-header">
          <h3 style="font-size:20px;font-weight:700;">${title}</h3>
          <button onclick="this.closest('.modal-overlay').remove()" style="background:none;border:none;cursor:pointer;">
            <span class="material-symbols-outlined">close</span>
          </button>
        </div>
        <div class="modal-body">${bodyHtml}</div>
        <div class="modal-footer">
          ${showCancel ? '<button onclick="this.closest(\'.modal-overlay\').remove()" class="btn-ghost">إلغاء</button>' : ''}
          <button class="btn-primary" id="modal-confirm">${confirmText}</button>
        </div>
      </div>`;
    document.body.appendChild(overlay);
    if (onConfirm) {
      document.getElementById('modal-confirm').addEventListener('click', () => { onConfirm(); overlay.remove(); });
    }
    return overlay;
  },

  confirmDelete(message, onConfirm) {
    this.modal('تأكيد الحذف', `<p>${message}</p>`, onConfirm, 'حذف', true);
  },

  formField(label, html) {
    return `<div style="margin-bottom:16px;"><label style="display:block;font-size:12px;font-weight:700;letter-spacing:0.05em;color:var(--on-surface-variant);margin-bottom:8px;">${label}</label>${html}</div>`;
  },

  pagination(current, total, perPage = 10, onPage) {
    const pages = Math.ceil(total / perPage);
    if (pages <= 1) return '';
    let html = '<div class="pagination">';
    html += `<button onclick="(${onPage})(${current - 1})" ${current <= 1 ? 'disabled style="opacity:0.3;cursor:not-allowed;"' : ''}><span class="material-symbols-outlined">chevron_right</span></button>`;
    for (let i = 1; i <= pages; i++) {
      if (i === current || i === 1 || i === pages || Math.abs(i - current) <= 2) {
        html += `<button class="${i === current ? 'active' : ''}" onclick="(${onPage})(${i})">${i}</button>`;
      } else if (html.slice(-6) !== '<span>') {
        html += '<span style="padding:0 8px;">...</span>';
      }
    }
    html += `<button onclick="(${onPage})(${current + 1})" ${current >= pages ? 'disabled style="opacity:0.3;cursor:not-allowed;"' : ''}><span class="material-symbols-outlined">chevron_left</span></button>`;
    html += '</div>';
    return html;
  },

  stats(items) {
    return items.map(s => `
      <div class="stat-card flex items-center justify-between">
        <div>
          <div style="font-size:12px;font-weight:700;letter-spacing:0.05em;color:var(--on-surface-variant);margin-bottom:4px;">${s.label}</div>
          <div style="font-size:24px;font-weight:600;color:${s.color || 'var(--primary)'};">${s.value}</div>
        </div>
        <div style="width:48px;height:48px;display:flex;align-items:center;justify-content:center;background:${s.bg || 'var(--primary-container)'};color:${s.iconColor || 'var(--container-gold)'};">
          <span class="material-symbols-outlined">${s.icon}</span>
        </div>
      </div>
    `).join('');
  },

  statusBadge(status) {
    const classes = {
      'نشط': 'badge-success', 'غير نشط': 'badge-neutral',
      'مدفوعة': 'badge-success', 'مدفوعة جزئياً': 'badge-warning', 'غير مدفوعة': 'badge-danger',
      'مدفوع': 'badge-success', 'آجل': 'badge-warning', 'مرتجع': 'badge-danger',
      'مكتمل': 'badge-success', 'قيد النقل': 'badge-info', 'قيد المراجعة': 'badge-warning', 'ملغي': 'badge-danger',
      'متوفر': 'badge-success', 'منخفض': 'badge-warning', 'غير متوفر': 'badge-neutral',
      'معلق': 'badge-warning',
      'تم التحقق': 'badge-success',
      'قبض': 'badge-success', 'صرف': 'badge-danger',
    };
    return `<span class="badge ${classes[status] || 'badge-neutral'}">${status}</span>`;
  }
};

// Initialize
document.addEventListener('DOMContentLoaded', () => {
  DB.init();
  Auth.init();
  Auth.checkAuth();

  const currentPage = document.body.dataset.page || '';
  if (currentPage !== 'login' && currentPage) {
    const sidebarContainer = document.getElementById('sidebar-container');
    if (sidebarContainer) sidebarContainer.innerHTML = Nav.render(currentPage);
  }

  // Activate current nav
  document.querySelectorAll('.sidebar-nav a').forEach(a => {
    if (a.href.endsWith(window.location.pathname)) a.classList.add('active');
  });
});
