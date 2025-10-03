#!/usr/bin/env bash
# =============================================================================
# Script:       Uninstaller de aplicaciones macOS
# Autor:        Jose Miguel Rosas Jimenez
# Fecha:        2025-10-03
# Descripción:  Lista todas las aplicaciones instaladas en macOS, incluso 
#               aquellas dentro de subcarpetas, permite seleccionar una app
#               y eliminarla completamente, incluyendo cachés y preferencias.
# Motivo:       Creado para facilitar la desinstalación completa de aplicaciones
#               en macOS, especialmente aquellas que se instalan en subcarpetas 
#               o generan archivos residuales en el sistema, evitando dejar 
#               basura que pueda afectar el rendimiento del equipo.
# Tecnologías:  bash, find, rm, sort
# Notas:        Incluye un spinner de loading mientras busca aplicaciones.
# =============================================================================

# ---------------------------------------------------------------------------
# CONFIGURACIÓN
# ---------------------------------------------------------------------------

# Rutas donde se buscarán aplicaciones
SEARCH_PATHS=(
  "/Applications"
  "/System/Applications"
  "$HOME/Applications"
)

# Archivo temporal para almacenar apps encontradas
TMP_FILE=$(mktemp)
> "$TMP_FILE"

# ---------------------------------------------------------------------------
# FUNCIONES
# ---------------------------------------------------------------------------

# Spinner animado mientras un proceso está corriendo
# Recibe como parámetro el PID del proceso a monitorear
spin() {
  local -a marks=('|' '/' '-' '\')
  local i=0
  while kill -0 "$1" 2>/dev/null; do
    printf "\r🔍 Buscando apps... %s" "${marks[i]}"
    ((i=(i+1)%4))
    sleep 0.1
  done
  printf "\r✅ Búsqueda completada!        \n"
}

# ---------------------------------------------------------------------------
# BÚSQUEDA DE APLICACIONES
# ---------------------------------------------------------------------------

# Ejecuta la búsqueda en segundo plano para mostrar spinner
(
  for path in "${SEARCH_PATHS[@]}"; do
    if [ -d "$path" ]; then
      # Buscar recursivamente todos los .app en la ruta
      find "$path" -name "*.app" -type d | while IFS= read -r app; do
        APP_NAME="$(basename "$app" .app)"  # Extrae nombre limpio
        echo "$APP_NAME|$app" >> "$TMP_FILE"
      done
    fi
  done
) &
PID=$!

# Mostrar spinner mientras se ejecuta la búsqueda
spin $PID
wait $PID

# Ordenar apps por nombre y eliminar duplicados
sort -t'|' -k1,1 -u "$TMP_FILE" > "${TMP_FILE}_sorted"

# Cargar resultados en un array
APPS=()
while IFS= read -r line; do
  APPS+=("$line")
done < "${TMP_FILE}_sorted"

# Limpiar archivos temporales
rm "$TMP_FILE" "${TMP_FILE}_sorted"

# ---------------------------------------------------------------------------
# LISTADO DE APLICACIONES
# ---------------------------------------------------------------------------

echo "📦 Aplicaciones instaladas:"
i=1
for entry in "${APPS[@]}"; do
  NAME="${entry%%|*}"  # Solo el nombre limpio
  echo "$i) $NAME"
  ((i++))
done

# ---------------------------------------------------------------------------
# SELECCIÓN DE APLICACIÓN
# ---------------------------------------------------------------------------

echo ""
read -p "👉 Ingresa el número de la aplicación a desinstalar: " choice

# Validar entrada
if ! [[ "$choice" =~ ^[0-9]+$ ]] || [ "$choice" -lt 1 ] || [ "$choice" -gt "${#APPS[@]}" ]; then
  echo "❌ Opción inválida."
  exit 1
fi

# Extraer nombre y ruta de la app seleccionada
ENTRY="${APPS[$((choice-1))]}"
APP_NAME="${ENTRY%%|*}"
APP_PATH="${ENTRY##*|}"

echo ""
echo "🚀 Desinstalando $APP_NAME ..."
echo "📂 Ruta: $APP_PATH"

# ---------------------------------------------------------------------------
# ELIMINACIÓN DE LA APLICACIÓN
# ---------------------------------------------------------------------------

# Borrar la app
sudo rm -rf "$APP_PATH"

# Borrar datos del usuario
rm -rf ~/Library/Application\ Support/"$APP_NAME"
rm -rf ~/Library/Preferences/"$APP_NAME"*
rm -rf ~/Library/Caches/"$APP_NAME"*
rm -rf ~/Library/Logs/"$APP_NAME"*
rm -rf ~/Library/Containers/"$APP_NAME"*
rm -rf ~/Library/Saved\ Application\ State/"$APP_NAME"*

# Borrar datos del sistema
sudo rm -rf /Library/Application\ Support/"$APP_NAME"
sudo rm -rf /Library/Preferences/"$APP_NAME"*
sudo rm -rf /Library/Caches/"$APP_NAME"*
sudo rm -rf /Library/Logs/"$APP_NAME"*

echo "✅ $APP_NAME eliminado completamente."
echo "👨‍💻 Script creado por Jose Miguel Rosas Jimenez"
