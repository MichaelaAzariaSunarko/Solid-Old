#!/bin/sh
# Jalankan dari folder ini. Pastikan MySQL sudah menyala.
echo "Buka http://localhost:8000 di browser. Tekan Ctrl+C untuk berhenti."
php -S localhost:8000 -t frontend router.php
