@echo off
REM Kodda degisiklik yaptiktan sonra bunu calistir; dagitim klasoru yenilenir.
cd /d "%~dp0"
echo Once test calisiyor...
if not exist test_hesap.py ( echo ATLANDI: test_hesap.py yok, gercek dokum testi bu kopyada kosmadi. ) else ( py -3.13 test_hesap.py )
if errorlevel 1 ( echo. & echo KARAR TESTI GECMEDI - exe yapilmadi. & pause & exit /b 1 )
py -3.13 test_net_maas.py
if errorlevel 1 ( echo. & echo NET MAAS TESTI GECMEDI - exe yapilmadi. & pause & exit /b 1 )
if not exist test_pekten_net.py ( echo ATLANDI: test_pekten_net.py yok, gercek dokum testi bu kopyada kosmadi. ) else ( py -3.13 test_pekten_net.py )
if errorlevel 1 ( echo. & echo PEK-TEN NET TESTI GECMEDI - exe yapilmadi. & pause & exit /b 1 )
if not exist test_ilk_ay.py ( echo ATLANDI: test_ilk_ay.py yok, gercek dokum testi bu kopyada kosmadi. ) else ( py -3.13 test_ilk_ay.py )
if errorlevel 1 ( echo. & echo ILK AY TESTI GECMEDI - exe yapilmadi. & pause & exit /b 1 )
py -3.13 test_veri_cek.py
if errorlevel 1 ( echo. & echo VERI CEKICI TESTI GECMEDI - exe yapilmadi. & pause & exit /b 1 )
echo.
echo Tek dosyalik tarayici surumu yapiliyor (dagitim\Maas Haczi.html)...
node web\tek_dosya_uret.js
if errorlevel 1 ( echo. & echo TEK DOSYA HTML YAPILAMADI - exe de yapilmadi. & pause & exit /b 1 )
echo.
echo Test gecti. Exe yapiliyor (1-2 dakika)...
py -3.13 -m PyInstaller --noconfirm --onefile --windowed --name "Maas Haczi" --hidden-import xlrd --hidden-import docx --hidden-import openpyxl --collect-data docx --distpath "dagitim" --workpath "build" --specpath "build" arayuz.py
if errorlevel 1 ( echo. & echo EXE YAPILAMADI. & pause & exit /b 1 )
copy /y ayarlar.json dagitim\ayarlar.json >nul
echo.
echo BITTI. dagitim klasorunu flasa kopyala.
pause
