# تطبيق كشف الأمراض الجلدية (Skin Disease Detection)

هذا التطبيق هو نظام متكامل يساعد المستخدمين على الكشف عن الأمراض الجلدية وتحديدها باستخدام تقنيات الذكاء الاصطناعي، بالإضافة إلى توفير سجل للفحوصات ومساعد ذكي للإجابة على الاستفسارات الطبية.

## 🌟 المميزات الرئيسية

### 1. الكشف عن الأمراض (Disease Detection)

- يمكن للمستخدم التقاط صورة مباشرة أو اختيار صورة من المعرض.
- يتم تحليل الصورة باستخدام نموذج ذكاء اصطناعي لتحديد نوع المرض الجلدي.
- عرض النتيجة مع نسبة الثقة (Confidence Score) ومعلومات تفصيلية عن المرض والعلاج المقترح.

### 2. سجل الفحوصات (History)

- يتم حفظ جميع عمليات الفحص تلقائياً.
- يدعم التطبيق التخزين المحلي (Local Storage) باستخدام **Hive** والتخزين السحابي (Cloud Storage) باستخدام **Firebase Firestore**.
- يمكن للمستخدم تصفح الفحوصات السابقة أو حذفها.

### 3. المساعد الطبي الذكي (AI Chat Doctor)

- دردشة تفاعلية مع مساعد ذكي مدعوم بتقنية **Google Gemini AI**.
- يمكن للمستخدم طرح أسئلة طبية والحصول على إجابات مفصلة ومهنية.

### 4. إدارة الحسابات (Authentication)

- تسجيل الدخول وإنشاء حساب جديد آمن باستخدام **Firebase Auth**.

---

## 🏗️ الهيكلية البرمجية (Architecture)

تم بناء التطبيق وتحديثه باستخدام مبادئ **Clean Architecture** لضمان الجودة، قابلية التوسع، وسهولة الصيانة. ينقسم الكود إلى ثلاث طبقات رئيسية:

### 1. Presentation Layer (طبقة العرض)

- تحتوي على الشاشات (UI) وإدارة الحالة (State Management).
- نستخدم **Flutter Bloc (Cubit)** لفصل منطق العرض عن الواجهات.
- المسار: `lib/features/[feature_name]/presentation/`

### 2. Domain Layer (طبقة النطاق)

- تحتوي على قواعد العمل الأساسية (Business Logic).
- تشمل الكيانات (**Entities**) ، حالات الاستخدام (**UseCases**)، وواجهات المستودعات (**Repository Interfaces**).
- هذه الطبقة مستقلة تماماً عن أي مكتبات خارجية أو تفاصيل تقنية.
- المسار: `lib/features/[feature_name]/domain/`

### 3. Data Layer (طبقة البيانات)

- مسؤولة عن جلب البيانات من المصادر المختلفة (API, Firebase, Hive).
- تحتوي على النماذج (**Models**)، مصادر البيانات (**Data Sources**)، وتنفيذ المستودعات (**Repository Implementations**).
- المسار: `lib/features/[feature_name]/data/`

---

## 🛠️ التقنيات والمكتبات المستخدمة

- **State Management**: `flutter_bloc`
- **Dependency Injection**: `get_it`, `injectable`
- **Navigation**: `go_router`
- **Networking**: `dio`
- **Local Storage**: `hive`
- **Backend & Auth**: `firebase_core`, `firebase_auth`, `cloud_firestore`
- **AI Integration**: `google_generative_ai` (Gemini)
- **Utilities**: `equatable`, `dartz`, `flutter_screenutil`, `intl`, `uuid`

---

## 🚀 طريقة التشغيل

1. تأكد من تثبيت Flutter SDK.
2. قم بتشغيل الأمر التالي لترتيب الاعتماديات وإنشاء ملفات الحقن (Dependency Injection):
   ```bash
   flutter pub get
   flutter packages pub run build_runner build
   ```
3. ابدأ التطبيق:
   ```bash
   flutter run
   ```
