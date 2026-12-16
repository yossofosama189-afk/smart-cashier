@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ====================================================
echo   بناء نسخة ويندوز الحديثة (Electron EXE)
echo ====================================================
call npm install
if errorlevel 1 goto error
call npm run build:exe
if errorlevel 1 goto error
echo.
echo تم البناء بنجاح! افتح مجلد dist وستجد ملفات .exe جاهزة.
pause
exit /b 0
:error
echo حدث خطأ. تأكد من تثبيت Node.js من nodejs.org أو استخدم GitHub Actions كما في ملف README_AR.txt.
pause
exit /b 1
