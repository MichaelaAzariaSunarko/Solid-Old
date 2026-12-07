@echo off
rem Jalankan dari folder ini. Pastikan MySQL di XAMPP sudah Start.
echo Buka http://localhost:8000 di browser. Tekan Ctrl+C untuk berhenti.
php -S localhost:8000 -t frontend router.php
