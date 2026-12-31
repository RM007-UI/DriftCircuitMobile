# راهنمای ساخت APK — Drift Circuit Mobile

## پیش‌نیازهای Runner

این پروژه Unreal Engine 5.4 و Android ARM64 را هدف می‌گیرد. یک Windows self-hosted runner لازم است که این موارد روی آن نصب و قابل شناسایی باشند:

- Unreal Engine 5.4 با پشتیبانی C++ و ابزار Unreal Automation Tool
- Visual Studio 2022 و C++ toolchain سازگار با همان نسخه‌ی UE
- Android Studio / Android SDK / Android NDK / JDK مطابق ماتریس سازگاری UE 5.4
- فضای خالی کافی برای پروژه، Intermediate، Saved و خروجی پکیج اندروید

GitHub-hosted `windows-latest` به‌صورت عادی Unreal Engine را شامل نمی‌شود؛ به همین دلیل workflow عمداً روی self-hosted runner اجرا می‌شود و نصب موتور یا دسترسی به حساب Epic را دور نمی‌زند.

## ثبت Runner در مخزن

1. در مخزن، `Settings → Actions → Runners → New self-hosted runner` را باز کن.
2. سیستم‌عامل Windows x64 را انتخاب و دستورات نمایش‌داده‌شده‌ی GitHub را روی کامپیوتر دارای Unreal Engine اجرا کن.
3. در مرحله‌ی پیکربندی Runner، labelهای `UE5` و `Android` را نیز اضافه کن. labelهای پیش‌فرض `self-hosted`, `Windows`, و `X64` هم باید موجود باشند.
4. Runner باید در وضعیت **Idle/Online** باشد تا Workflow اجرا شود.

## متغیر UE_ROOT

در مسیر `Settings → Secrets and variables → Actions → Variables` یک Repository variable بساز:

- Name: `UE_ROOT`
- Value: مسیر نصب موتور، مثلاً `D:\Epic Games\UE_5.4`

این مسیر باید مستقیماً شامل پوشه‌ی `Engine` باشد.

## اجرای Build

1. وارد تب **Actions** شو.
2. Workflow با نام **Android Package (UE5)** را انتخاب کن.
3. روی **Run workflow** بزن.
4. پس از اجرای موفق، از قسمت Artifacts فایل `DriftCircuitMobile-Android-APK` را دریافت کن.

## ساخت محلی بدون GitHub Actions

در PowerShell و از ریشه‌ی مخزن:

```powershell
$env:UE_ROOT = 'D:\Epic Games\UE_5.4'
.\Scripts\Build-Android.ps1
```

اسکریپت فایل سورس را در مسیر `RaveDriftMobile` انتظار دارد. در Workflow این فایل از `ProjectSource.tar.gz.b64` Decode و Extract می‌شود. برای باز کردن دستی پروژه، همین فایل را با Base64 decode کن، آرشیو `tar.gz` را Extract کن و سپس `RaveDriftMobile/RaveDriftMobile.uproject` را در Unreal Editor باز کن.

## خروجی و عیب‌یابی

- خروجی‌های APK در `BuildOutput` ایجاد می‌شوند و Workflow آن‌ها را به‌عنوان Artifact آپلود می‌کند.
- خطای `UE_ROOT is missing` یعنی Repository variable تعریف نشده است.
- خطای پیدا نشدن `RunUAT.bat` یعنی مسیر UE_ROOT اشتباه است یا موتور کامل نصب نشده است.
- خطاهای Android SDK/NDK یا JDK معمولاً از نصب/پیکربندی نسخه‌ی ناسازگار ناشی می‌شوند؛ از Android SDK Setup خود Unreal و نسخه‌های توصیه‌شده برای UE 5.4 استفاده کن.
- شکست Compile یا Cook باید از لاگ همان Job در تب Actions بررسی شود.

**مهم:** سورس فعلی یک Prototype قابل توسعه است. چون در این محیط Unreal Engine نصب نشده، کامپایل C++ و اجرای واقعی APK هنوز تأیید نشده‌اند.