@echo off
REM iniciar_interfaz.bat - Abre la aplicación "Monitor de trafico".
REM Instala las dependencias la primera vez. Acepta las mismas opciones que app.py.
cd /d "%~dp0"
python -c "import PySide6, websockets, numpy, cv2" 2>nul || (
    echo Instalando dependencias del programa...
    python -m pip install -r requirements.txt
)
python app.py %*
if errorlevel 1 pause
