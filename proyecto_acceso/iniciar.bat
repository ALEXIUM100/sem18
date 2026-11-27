@echo off
cd /d "%~dp0"
if not exist venv\Scripts\python.exe python -m venv venv || goto error
venv\Scripts\python.exe -m pip install django || goto error
venv\Scripts\python.exe manage.py migrate || goto error
venv\Scripts\python.exe manage.py shell -c "from django.contrib.auth.models import User; import sys; sys.exit(0 if User.objects.exists() else 1)"
if errorlevel 1 (
    echo.
    echo Crea tu usuario. La contrasena no se ve al escribirla.
    venv\Scripts\python.exe manage.py createsuperuser || goto error
)
echo.
echo Abre en el navegador: http://127.0.0.1:8000/
venv\Scripts\python.exe manage.py runserver
:error
pause
