# نقدي برو — Naqdi Pro

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5"/>
  <img src="https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white" alt="CSS3"/>
  <img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JavaScript"/>
  <img src="https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwind-css&logoColor=white" alt="Tailwind CSS"/>
  <br/>
  <img src="https://img.shields.io/badge/Hive-FF7A00?style=for-the-badge&logo=hive&logoColor=white" alt="Hive"/>
  <img src="https://img.shields.io/badge/BLoC-29B6F6?style=for-the-badge&logo=bloc&logoColor=white" alt="BLoC"/>
  <img src="https://img.shields.io/badge/Go_Router-4285F4?style=for-the-badge&logo=go&logoColor=white" alt="Go Router"/>
  <img src="https://img.shields.io/badge/GetIt-764ABC?style=for-the-badge&logo=getit&logoColor=white" alt="GetIt"/>
  <img src="https://img.shields.io/badge/fl_chart-FF6384?style=for-the-badge&logo=chartdotjs&logoColor=white" alt="fl_chart"/>
</p>

<p align="center">
  <strong>Naqdi Pro</strong> — An advanced financial management and accounting system built with Flutter (cross-platform) and a companion web interface. Designed for small to medium businesses to manage accounts, sales, purchases, expenses, customers, products, and more — with full Arabic RTL support.
</p>

---

## ✨ Features

| Feature | Description |
|---|---|
| **Dashboard** | Real-time financial overview with charts and key metrics |
| **Chart of Accounts** | Full double-entry accounting with journal entries |
| **Sales & Purchases** | Track transactions, invoices, and payment statuses |
| **Customer Management** | Manage customer profiles, balances, and history |
| **Product Management** | Inventory tracking with stock levels and pricing |
| **Expenses** | Record and categorize operational expenses |
| **Bonds & Transfers** | Financial bonds, journal vouchers, and fund transfers |
| **Damaged Items** | Track damaged, returned, or written-off inventory |
| **Zakat Calculation** | Automated Zakat/alms calculation based on assets |
| **Reports** | Generate financial reports (income, balance sheet, etc.) |
| **Multi-User Roles** | Admin, accountant, and warehouse roles with permissions |
| **RTL-First UI** | Full Arabic right-to-left interface |

---

## 🏗 Architecture

```
naqdi_pro/              ← Flutter cross-platform application
├── lib/
│   ├── core/           ← Shared models, theme, constants, widgets
│   │   ├── data/models/
│   │   ├── presentation/widgets/
│   │   ├── theme/
│   │   ├── constants/
│   │   └── utils/
│   ├── config/         ← Routes, service locator (DI)
│   ├── features/       ← Feature modules (BLoC pattern)
│   │   ├── accounts/
│   │   ├── bonds/
│   │   ├── customers/
│   │   ├── dashboard/
│   │   ├── zakat/
│   │   └── ...
│   ├── app.dart
│   └── main.dart

*.html, css/, js/       ← Web companion interface (Tailwind CSS)
```

### Tech Stack

- **Flutter** (Dart) — Cross-platform mobile/desktop/web app
- **BLoC / Cubit** — State management pattern
- **Hive** — Lightweight local NoSQL database
- **Go Router** — Declarative routing
- **GetIt** — Service locator / dependency injection
- **fpdart** — Functional programming utilities
- **fl_chart** — Interactive financial charts
- **intl** — Internationalization & formatting
- **HTML + Tailwind CSS** — Responsive companion web UI

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK >= 3.4.3
- Dart SDK >= 3.4.3

### Installation

```bash
# Clone the repository
git clone https://github.com/fahm99/naqdi-pro-Accounting-System.git
cd naqdi-pro-Accounting-System

# Navigate to the Flutter app
cd naqdi_pro

# Get dependencies
flutter pub get

# Run the app
flutter run
```

The web companion can be served directly by opening `index.html` in a browser or using any static file server.

### Test Accounts

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Accountant | `accountant` | `acc123` |
| Warehouse | `warehouse` | `wh123` |

---

## 📸 Screenshots

> *Coming soon*

---

## 🧪 Build Targets

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web

# Windows
flutter build windows

# macOS
flutter build macos

# Linux
flutter build linux
```

---

## 🤝 Contributing

Contributions are welcome! Please open an issue or submit a pull request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

<p align="center">
  <strong>نقدي برو</strong> — Financial Heritage Accounting System
  <br/>
  Built with ❤️
</p>
