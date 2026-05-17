@echo off
echo Discord Bot'u GitHub Repository'sine Push Etme
echo ==============================================
echo Repository: https://github.com/alperen326982-png/dc-bot-al-an-railwey.git
echo.
echo 1. Git kontrolu...
where git >nul 2>&1
if %errorlevel% equ 0 (
    echo Git yuklu.
    goto :GIT_READY
)

echo Git yuklu degil! Lutfen manuel yukleyin:
echo 1. https://git-scm.com/download/win adresine gidin
echo 2. Git for Windows'u indirin
echo 3. Kurulumu tamamlayin
echo 4. Bu scripti tekrar calistirin
pause
exit /b 1

:GIT_READY
echo Git versiyonu: 
git --version

echo.
echo 2. Git repository'si olusturuluyor...
git init

echo.
echo 3. Tum dosyalar ekleniyor (git add .)...
git add .

echo.
echo 4. .env dosyasi .gitignore'da oldugu icin eklenmeyecek
echo    (guvenlik nedeniyle)

echo.
echo 5. Commit yapiliyor...
git commit -m "Discord bot for Railway deployment - Clean version"

echo.
echo 6. GitHub repository'si ekleniyor...
git remote add origin https://github.com/alperen326982-png/dc-bot-al-an-railwey.git

echo.
echo 7. Branch ismi main olarak ayarlaniyor...
git branch -M main

echo.
echo 8. GitHub'a yukleniyor...
echo GitHub kullanici adi ve sifreniz istenebilir...
git push -u origin main

echo.
if %errorlevel% equ 0 (
    echo BASARILI! Proje GitHub'a yuklendi.
    echo.
    echo Repository: https://github.com/alperen326982-png/dc-bot-al-an-railwey
    echo.
    echo SIMDI RAILWAY'DE DEPLOY EDIN:
    echo 1. https://railway.app adresine gidin
    echo 2. GitHub hesabinizla baglanin
    echo 3. dc-bot-al-an-railwey repository'sini secin
    echo 4. Deploy butonuna tiklayin
    echo 5. Variables kismina TOKEN ekleyin
) else (
    echo HATA: GitHub'a yukleme basarisiz.
    echo.
    echo SEBEPLERI:
    echo 1. Repository public mi? (Evet, public dediniz)
    echo 2. Internet baglantisi
    echo 3. GitHub kimlik dogrulama
    echo.
    echo COZUM: GitHub web arayuzunden yukleyin
)

echo.
pause