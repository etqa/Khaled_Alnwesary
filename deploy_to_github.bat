@echo off
setlocal enabledelayedexpansion

echo.
echo ==========================================
echo [1/5] تنظيف المشروع...
echo [1/5] Cleaning Project...
echo ==========================================
call flutter clean

echo.
echo ==========================================
echo [2/5] جلب المكتبات...
echo [2/5] Fetching Dependencies...
echo ==========================================
call flutter pub get

echo.
echo ==========================================
echo [3/5] بناء تطبيق الويب (نسخة الإنتاج)...
echo [3/5] Building Web App (Release)...
echo ==========================================
:: نبني بدون --base-href لأن index.html يتعامل معه ديناميكياً لـ GitHub Pages و Cloudflare
call flutter build web --release

echo.
echo ==========================================
echo [4/5] تحضير البناء للنشر...
echo [4/5] Preparing Web Build for Deployment...
echo ==========================================
:: نسخ README.md إلى مجلد البناء
if exist README.md (
    copy README.md build\web\
) else (
    echo README.md not found, skipping...
)

:: إنشاء ملف .nojekyll لمنع GitHub Pages من تجاهل الملفات
echo. > build\web\.nojekyll

echo.
echo ==========================================
echo [5/5] رفع البناء إلى GitHub...
echo [5/5] Pushing Web Build to GitHub...
echo ==========================================
pushd build\web

:: تهيئة مستودع git جديد في مجلد البناء
git init
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git

:: التبديل إلى فرع main
git checkout -b main

:: إضافة وحفظ التغييرات
git add .
git commit -m "Deploy Web: %date% %time%"

:: رفع إجباري إلى الفرع main البعيد (استبدال المستودع بنسخة الويب فقط)
git push -u origin main --force

popd

echo.
echo ==========================================
echo نجح! 
echo Success! 
echo تم نشر نسخة الويب على:
echo The web version has been deployed to:
echo https://YOUR_USERNAME.github.io/YOUR_REPO/
echo ==========================================
pause
