## Drift Circuit Mobile — Unreal Engine 5 / Android

پروژه‌ی مستقل رالی سه‌بعدی موبایل با UE 5.4 و C++. فایل `ProjectSource.tar.gz.b64` بسته‌ی فشرده‌ی سورس پروژه به‌شکل Base64 است؛ Workflow آن را در زمان Build Decode و Extract می‌کند.

برای ساخت APK از تب **Actions**، workflow با نام **Android Package (UE5)** را اجرا کن.

**محدودیت مهم:** این Build به یک Windows self-hosted runner با Unreal Engine 5.4 و Android SDK/NDK سازگار نیاز دارد. GitHub-hosted runner به‌صورت پیش‌فرض Unreal Engine نصب‌شده ندارد. مراحل آماده‌سازی در [BUILDING.md](BUILDING.md) آمده است.