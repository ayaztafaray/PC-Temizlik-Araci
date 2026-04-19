@echo off
:: Yönetici yetkisi kontrolü
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo LUTFEN YONETICI OLARAK CALISTIRIN!
    pause
    exit
)

title PC FULL TEMIZLIK - @ayaztafaray
color 0a

:menu
cls
echo ======================================================
echo    PC VE COP KUTUSU TAMAMEN TEMIZLENIYOR...
echo.
echo    SOSYAL MEDYA HESABIM: instagram.com/ayaztafaray
echo    INSTAGRAM: ayaztafaray
echo ======================================================
echo.

:: 1. TÜM SÜRÜCÜLERDEKİ ÇÖP KUTUSUNU ZORLAYARAK SİL
echo [+] Cop kutusu her disk icin temizleniyor...
:: Bu komut bilgisayardaki tüm sürücüleri (C, D, E...) tarar ve $Recycle.Bin klasörlerini uçurur.
for /f "tokens=1 delims=\" %%i in ('wmic logicaldisk get deviceid ^| findstr ":"') do (
    rd /s /q "%%i\$Recycle.Bin" 2>nul
)
echo [!] Cop kutusu bosaltildi.

:: 2. RAM VE DNS TEMİZLİĞİ
echo [+] RAM ve Baglanti onbellegi temizleniyor...
ipconfig /flushdns >nul 2>&1

:: 3. TEMP VE SİSTEM ARTIKLARI
echo [+] Sistemdeki tum gereksiz dosyalar siliniyor...
del /s /f /q "%temp%\*.*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
mkdir "%temp%"
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
rd /s /q "C:\Windows\Temp" >nul 2>&1
mkdir "C:\Windows\Temp"
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1

:: 4. LOG TEMİZLİĞİ (Diski rahatlatır)
echo [+] Sistem gecmisi (Logs) temizleniyor...
for /F "tokens=*" %%G in ('wevtutil.exe el') DO (wevtutil.exe cl "%%G") >nul 2>&1

echo.
echo ======================================================
echo    ISLEM TAMAM! COP KUTUSU VE ARTIKLAR SILINDI.
echo    Instagram: @ayaztafaray
echo ======================================================
pause