# Sistema con login y control de acceso en Django

Proyecto web en Django que protege secciones mediante inicio de sesión.

## Funciones
- Página principal pública con información general y enlaces.
- Secciones protegidas: Panel, Reportes y Perfil.
- Redirección automática al login si no hay una sesión activa.
- Indicador del usuario activo.
- Opción para cerrar sesión.
- Diseño con estilos CSS.

## Tecnologías
Python, Django, HTML, CSS y SQLite.

## Cómo ejecutarlo (Windows)

Se necesita Python 3.12 o más nuevo. Desde la carpeta principal del repositorio:

```powershell
cd proyecto_acceso
python -m venv venv
venv\Scripts\python.exe -m pip install django
venv\Scripts\python.exe manage.py migrate
venv\Scripts\python.exe manage.py createsuperuser
venv\Scripts\python.exe manage.py runserver
```

Luego abrir http://127.0.0.1:8000/

## Autor
Alexi - Universidad Gerardo Barrios
