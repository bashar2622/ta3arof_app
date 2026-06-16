# 📱 Ta3arof (تعارف) – Full-Stack Real-Time Social Platform

A highly responsive, production-ready social networking and chatting platform. The project is architecture-driven, built using a robust **Laravel RESTful API** on the backend and a high-performance, dynamic **Flutter Mobile Application** on the frontend.

---

## 🏗️ Mono-Repo Architecture & Folder Structure

The repository is structured as a Mono-Repo to keep both client and server applications synchronized, utilizing **Clean Architecture** for mobile and **MVC-API** for the backend:

```text
ta3arof_app/
│
├── back_end/                     # Laravel Backend Core Application
│   ├── app/                      # Business logic (Models, Controllers, Middleware)
│   ├── config/                   # Global framework & package configurations
│   ├── database/                 # Migrations, Database Seeders, and Factories
│   ├── routes/                   # API routes (`api.php`) and WebSocket channels (`channels.php`)
│   └── tests/                    # Automated Feature and Unit testing suites
|
├── front_end/                    # Flutter Frontend Mobile Application
│   ├── lib/
│   │   ├── core/                 # Shared core components (Config, Constants, Services, Utils)
│   │   │     ├── config/                   # إعدادات التطبيق، الموجهات والمسارات (Routes & Redirects)
│   │   │     ├── constantse/               # الألوان، الروابط (API Endpoints)، والمفاتيح الثابتة
│   │   │     ├── error/                    # معالجة الأخطاء (Exceptions & Failures)
│   │   │     ├── services/                 # خدمات النظام (Socket, Location, Dependency Injection)
│   │   │     └── utils/                    # دوال مساعدة (Validation, Responsive, Permissions)
│   │   ├── data/                 # الموديلات العامة والمستودعات المركزية (إذا لزم الأمر)
│   │   ├── features/             # App features (Isolated modules: auth, chat, profile)
│   │   │     └── feature Name/        # Feature-First layers: data, domain, presentation
│   │   │           ├── data/                 # الموديلات ومصادر البيانات (Data Sources) للميزة
│   │   │           ├── domain/               # الكيانات (Entities) وحالات الاستخدام (Use Cases)
│   │   │           └── presentation/         # واجهات المستخدم (UI) وإدارة الحالة (Bloc/Riverpod)
│   │   ├── shared/               # Reusable UI configurations (Extensions, Styles, Widgets)
│   │   │     ├── extenstions/              # Extension methods لـ BuildContext, String, etc.
│   │   │     ├── styles/                   # النصوص والتنسيقات المشتركة
│   │   │     └── widgets/                  # الأزرار والحقول المخصصة التي تتكرر في التطبيق
│   │   ├── boostrap_app.dart         # Low-level service initialization layer
│   │   └── main.dart                 # Application entry point
├── docs/                         # Global project documentation and API specs
    └── screenshots/                  # High-quality production UI/UX Mockups

🧠 Technical Challenges & Engineering Innovations
Custom Dynamic Responsive Engine (Adaptive Design): Instead of relying on rigid third-party layout packages, I engineered a proprietary responsive layout engine inside front_end using Flutter’s LayoutBuilder combined with custom linear interpolation (AppScale). This allows typography, icons, padding, and UI components to automatically scale and adapt flawlessly to orientation changes and split-screen modes without layout glitches.

Optimized State Management & Fluid Loading States: Implemented clean state management using the BLoC pattern integrated with Skeletonizer. By treating loading states elegantly with declarative dummy-data injections, I eliminated layout shifts and completely removed the need for bulky boilerplate shimmer code.

Real-time Synchronization & Anti-Spam Sockets: Built an instant, bidirectional communication system leveraging Laravel WebSockets and Pusher protocols to handle concurrent user chatting interactions. Engineered an intelligent "Unread Messages Counter" and anti-spam throttling filters on the client side to track and accurately block multi-message flooding based on exact millisecond timestamp differences.

Gamification & Premium Monetization Engine: Engineered a scalable Premium & Badges system using a role-based architectural approach. Implemented dynamic profile "Boosting" mechanisms that adjust user discovery priority via optimized database indexing. Profile distinction features are managed globally via BLoC state mutations, ensuring instantaneous real-time UI updates once a premium tier is activated.

Context-Aware Push Notifications: Integrated Firebase Cloud Messaging (FCM) on top of the Clean Architecture (core/services) layer, ensuring that background notifications and system alerts are decoded, processed, and routed into proper local app redirects smoothly.


🛠️ Tech Stack & Dependencies

📱 Front-End (Flutter)
State Management: flutter_bloc / bloc for strict predictable state control.

Networking: dio client equipped with custom interceptors for secure HTTP requests.

Dependency Injection: get_it service locator for lazy singleton registrations.

Real-time Engine: dart_pusher_channels for real-time WebSocket channels management.

Local Storage: hive for high-performance offline caching of access tokens.

Animations: flutter_animate for building interactive, physics-based fluid UI transitions.

🌐 Back-End (Laravel)
Framework: Laravel (PHP) built as a Stateless RESTful API.

Database: MySQL with optimized indexing for relational profile structures.

Real-time Engine: Laravel Echo & BeyondCode WebSockets for local broadcast management.

Authentication: Laravel Sanctuam for secure, token-based API authentication guards.

Push Services: Firebase Admin SDK for managing remote notification payloads.

Architecture & Code Quality:

Implemented Clean Architecture combined with a Feature-Driven Approach in Flutter to ensure highly maintainable, scalable, and testable code.

Adhered strictly to SOLID Principles, decoupling business logic from UI using the MVVM pattern with Bloc state management.

Designed the Laravel backend utilizing the Service Layer and Repository Pattern to thin out controllers and isolate database dependencies.


📝 Coding Guidelines & Best Practices
Feature-First Rule: Every new frontend capability must be added inside the features/ directory and partitioned into data, domain, and presentation layers.

DRY (Don't Repeat Yourself): Any UI widget that is reused across multiple features must be abstracted and migrated to shared/widgets/.

Strict Design Tokens: Hardcoding colors manually (e.g., Colors.blue) inside presentation files is strictly prohibited. Developers must use the tokens defined in core/constantse/color_palette.dart.

Functional Error Handling: All asynchronous repository requests must wrap outputs inside an Either<Failure, Success> functional type using dartz to prevent unexpected run-time crashes.

🚀 Getting Started & Local Setup
🌐 1. Back-End Setup (Laravel)
Navigate to the backend directory:
cd back_end
Install dependencies and set up environment:
composer install
cp .env.example .env
php artisan key:generate
Configure your .env file database credentials, then run migrations and seeders:
php artisan migrate --seed
Start the local server and WebSocket server:
php artisan serve
php artisan queue:work --verbose
php artisan reverb:start --debug --host=0.0.0.0 --port=8080

📱 2. Front-End Setup (Flutter)
Navigate to the frontend directory:
cd front_end
flutter pub get
Generate automatic code configurations (if using code generators like Hive/Freezed):
flutter pub run build_runner build --delete-conflicting-outputs
Ensure your backend URL is set correctly in core/constantse/, connect your device/emulator, and run:
flutter run
```
