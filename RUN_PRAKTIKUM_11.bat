@echo off
echo ==========================================
echo Praktikum 11 - Pengujian Student Management
echo ==========================================
echo Pastikan file ini berada di folder project hasil clone.
echo.

python -m pip install -r requirements.txt
python -m pip install -r requirements-testing.txt

echo.
echo [1/3] Menjalankan Unit dan Integration Tests...
python -m pytest tests -v

echo.
echo [2/3] Mengukur Test Coverage...
python -m pytest tests --cov=app --cov=models --cov-report=term-missing --cov-report=html:tests_reports/coverage_html

echo.
echo [3/3] Membuat laporan HTML...
python -m pytest tests -q --html=tests_reports/report_praktikum.html --self-contained-html

echo.
echo Selesai. Periksa hasil terminal dan folder tests_reports.
pause
