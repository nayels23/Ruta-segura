#!/usr/bin/env bash
# Ejecuta con: bash pruebas.sh
# Compatible con Git Bash y Ubuntu; no necesita paquetes adicionales.
set -u
set -o pipefail

# Así también funciona si llamas al script desde otra carpeta.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1
errores=0

revisar() {
  local descripcion="$1"
  shift
  if "$@"; then
    printf 'PASA:  %s\n' "$descripcion"
  else
    printf 'FALLA: %s\n' "$descripcion"
    errores=$((errores + 1))
  fi
}

tiene_titulo() {
  grep -qE '<title>[[:space:]]*[^<[:space:]][^<]*</title>' index.html
}

tiene_cinco_paradas() {
  local cantidad
  cantidad=$(grep -c 'class="parada"' index.html) || return 1
  [ "$cantidad" -ge 5 ]
}

sin_coincidencias() {
  local patron="$1"
  local resultado

  # -I omite archivos binarios; -q evita mostrar contenido de los archivos.
  # El historial de Git y los archivos generados no se revisan aquí.
  if grep -rIqE \
    --exclude='pruebas.sh' \
    --exclude-dir='.git' \
    --exclude-dir='_site' \
    -- "$patron" .; then
    return 1
  else
    resultado=$?
    # grep devuelve 1 si no encontró coincidencias; 2 indica un error.
    if [ "$resultado" -eq 1 ]; then
      return 0
    fi
    printf '  No se pudo completar la revisión de archivos (grep: %s).\n' "$resultado" >&2
    return 1
  fi
}

revisar "Existe el archivo index.html" test -f index.html
revisar "La página tiene un título no vacío" tiene_titulo
revisar "La página menciona Ruta Segura" grep -q 'Ruta Segura' index.html
revisar "Hay al menos 5 paradas" tiene_cinco_paradas
revisar "No quedan marcas de conflicto" \
  sin_coincidencias '^(<<<<<<< |=======$|>>>>>>> )'

# Filtro educativo: reconoce algunos formatos de credenciales, no todos.
# Excluimos este script porque contiene los patrones. Una revisión manual y
# las alertas de GitHub siguen siendo necesarias; no se inspecciona el historial.
# Nunca agregues una credencial real para probar este filtro.
patron_secretos='(AKIA|ASIA)[0-9A-Z]{16}|lun_live_[A-Za-z0-9]{8,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,}|-----BEGIN (RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----'
revisar "No aparecen los formatos de secretos que revisamos" \
  sin_coincidencias "$patron_secretos"

if [ "$errores" -gt 0 ]; then
  printf '\nFallaron %s prueba(s). Corrige los mensajes de arriba.\n' "$errores"
  exit 1
fi

printf '\nTodas las pruebas pasaron. Ruta Segura está lista para el siguiente paso.\n'
