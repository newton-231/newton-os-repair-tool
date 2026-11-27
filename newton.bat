@echo off
:: [عنوان النافذة والألوان]
title Newton- Ultimate OS Repair & Optimization Tool
color 0A

:: [التحقق من صلاحيات المسؤول]
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo =====================================================
    echo ERROR: Please right-click and Run as Administrator!
    echo =====================================================
    pause
    exit /b
)

:: [اللوجو البرمجي والتوقيع الرسمي]
echo  ____________________________________________________
echo ^|                                                    ^|
echo ^|     _   _               _                             ^|
echo ^|    ^| \ ^| ^| ___ ___  _ ^| ^| ___  _ __                  ^|
echo ^|    ^|  \^| ^|/ _ \ \ \/ / _` ^|/ _ \^| '_ \                 ^|
echo ^|    ^| ^|\  ^|  __/  ^>  ^< (_^| ^| (_) ^| ^| ^| ^|                ^|
echo ^|    ^|_^| \_^|\___^| /_/\_\__,_^|\___/^|_^| ^|_^|                ^|
echo ^|                                                    ^|
echo ^|         POWERED BY: NEWTON ^& GEMINI AI            ^|
echo ^|____________________________________________________^|
echo.
echo ===================================================
echo     Welcome to Ultimate Repair ^& Optimization Tool
echo ===================================================
echo.
echo Created by Newton ^& Gemini for checking, repairing, 
echo and speed-up your Windows system safely.
echo.
echo Press any key to start our tool...
pause >nul
cls

echo ====================================
echo Starting Core Windows Repair...
echo ====================================
echo.

:: [1] فحص ملفات النظام وإصلاح التالف منها
echo [1/12] Checking System Files (SFC)...
sfc /scannow

echo.
:: [2] إصلاح صورة الويندوز ومطابقتها مع خوادم مايكروسوفت
echo [2/12] Repairing Windows Image (DISM RestoreHealth)...
DISM /Online /Cleanup-Image /RestoreHealth

echo.
:: [3] فحص مخزن مكونات النظام للتأكد من سلامته
echo [3/12] Checking Component Store (DISM ScanHealth)...
DISM /Online /Cleanup-Image /ScanHealth

echo.
:: [4] تنظيف مخزن المكونات لتوفير المساحة وتسريع النظام
echo [4/12] Cleaning Component Store...
DISM /Online /Cleanup-Image /StartComponentCleanup

echo.
:: [5] جدولة فحص القرص الصلب عند إعادة التشغيل القادمة للموافقة التلقائية
echo [5/12] Scheduling Disk Check on next reboot (CHKDSK)...
echo Y | chkdsk C: /f

echo.
echo ====================================
echo Starting Network ^& System Clean...
echo ====================================
echo.

:: [6] تنظيف كاش الـ DNS وإعادة تعيين إعدادات الشبكة بالكامل لإصلاح البينغ
echo [6/12] Repairing ^& Optimizing Network Stack...
ipconfig /flushdns
ipconfig /registerdns
ipconfig /release
ipconfig /renew
netsh winsock reset
netsh int ip reset

echo.
:: [7] حذف الملفات والمجلدات المؤقتة المتراكمة بالكامل (Temp & %temp%) وسلة المهملات
echo [7/12] Cleaning Deep Temp, Junk Files ^& Recycle Bin...
del /f /s /q %systemdrive%\*.tmp 2>nul
del /f /s /q %systemdrive%\*._mp 2>nul
del /f /s /q %systemdrive%\*.log 2>nul
del /f /s /q %systemdrive%\*.chk 2>nul
del /f /s /q %systemdrive%\*.old 2>nul

del /f /s /q "%windir%\temp\*.*" 2>nul
for /d %%p in ("%windir%\temp\*") do rmdir /s /q "%%p" 2>nul

del /f /s /q "%temp%\*.*" 2>nul
for /d %%p in ("%temp%\*") do rmdir /s /q "%%p" 2>nul

del /f /s /q "%windir%\Prefetch\*.*" 2>nul

:: تفريغ سلة المهملات صامتاً
powershell -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

echo.
:: [8] تشغيل أداة تنظيف الويندوز التلقائية (Cleanmgr) بدون إيقاف السكربت
echo [8/12] Running Automated Disk Cleanup (Cleanmgr)...
cleanmgr /autoclean /d C:

echo.
:: [9] عمل تحسين ذكي للهاردسك (Trim للـ SSD أو إلغاء تجزئة للـ HDD)
echo [9/12] Optimizing Disk Drive (Trim/Defrag)...
defrag C: /O

echo.
echo ====================================
echo Applying Advanced Safe Tweaks...
echo ====================================
echo.

:: [10] إيقاف خدمات التتبع وإرسال البيانات والخدمات غير الضرورية لتخفيف الضغط
echo [10/12] Disabling Telemetry ^& Delivery Optimization...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v "DODownloadMode" /t REG_DWORD /d 0 /f >nul 2>&1
sc config DiagTrack start= disabled >nul 2>&1
sc stop DiagTrack >nul 2>&1
sc config dmwappushservice start= disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d 0 /f >nul 2>&1

echo.
:: [11] إنشاء تقرير شامل عن مواصفات النظام وحفظه على سطح المكتب
echo [11/12] Generating System Report...
systeminfo > "%USERPROFILE%\Desktop\System_Report.txt"
echo Report saved to your Desktop as System_Report.txt

echo.
:: [12] محاولة تشغيل أوامر إقلاع النظام
echo [12/12] Boot Repair Commands...
bootrec /fixmbr 2>nul
bootrec /fixboot 2>nul
bootrec /rebuildbcd 2>nul

echo.
echo ====================================
echo Optimization ^& Repair Process Complete!
echo Developed by Newton ^& Gemini.
echo Please RESTART your PC to apply all fixes.
echo ====================================

pause