Uninstaller de Aplicaciones macOS

Autor: Jose Miguel Rosas Jimenez 

Fecha de creación: 03/10/2025
Lenguaje: Bash
Sistema: macOS
⸻

📌 Descripción

Este script permite listar y desinstalar completamente aplicaciones en macOS, incluyendo aquellas que se instalan en subcarpetas o generan archivos residuales en el sistema y en la carpeta del usuario.
Elimina:
	•	La aplicación .app principal.
	•	Cachés, preferencias y logs.
	•	Datos en ~/Library y /Library.

Motivo de creación:
Facilitar la desinstalación completa de apps en macOS, evitando dejar basura que pueda afectar el rendimiento del equipo.

⸻

🚀 Características
	•	Busca aplicaciones recursivamente en /Applications, /System/Applications y ~/Applications.
	•	Maneja correctamente nombres con espacios (Visual Studio Code, Poly Lens Desktop, etc.).
	•	Spinner de loading mientras busca apps.
	•	Lista numerada para seleccionar la aplicación a eliminar.
	•	Borra archivos residuales del usuario y del sistema.
	•	Script modular y profesionalmente documentado.

⸻

🛠 Instalación
	1.	Clona o descarga el script Unistall.sh en tu Mac:

git clone <repo-url>
cd <carpeta-del-script>

	2.	Asegúrate de que tenga permisos de ejecución:

chmod +x Unistall.sh


⸻

📋 Uso

Ejecuta el script con bash:

bash Unistall.sh

	1.	Espera a que el spinner termine de buscar todas las aplicaciones instaladas.
	2.	Se mostrará una lista numerada con todas las apps detectadas.
	3.	Ingresa el número de la aplicación que deseas desinstalar.
	4.	El script eliminará la aplicación y todos sus archivos residuales.

⚠️ Requiere permisos de administrador (sudo) para eliminar archivos en /Library.

⸻

📂 Estructura del Script
	•	Búsqueda de aplicaciones: find recursivo en rutas definidas.
	•	Spinner de loading: función spin para indicar progreso visual.
	•	Selección de aplicación: lista numerada y validación de input.
	•	Eliminación completa: borra .app + librerías + cachés + logs.

⸻

🔧 Requisitos
	•	macOS
	•	Bash (por defecto en macOS)
	•	Permisos de administrador para eliminar archivos en /Library

⸻

📝 Créditos

Script creado por Jose Miguel Rosas Jimenez.

⸻

💡 Mejoras futuras
	•	Búsqueda de apps por nombre en tiempo real (filtro tipo grep).
	•	Confirmación previa de archivos que se eliminarán.
	•	Log de apps eliminadas para seguimiento.