# Ruta Segura

[![Pipeline Ruta Segura](https://github.com/nayels23/ruta-segura/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/nayels23/ruta-segura/actions/workflows/ci.yml)

**Autora:** Nayeli G. · GitHub: [nayels23](https://github.com/nayels23)

**Estado de esta entrega:** código y documentación preparados para implementar el reto. El repositorio, las publicaciones, los Pull Requests, los tags y los recursos de AWS todavía deben crearse o verificarse. La insignia mostrará el estado real cuando exista el workflow en GitHub; no constituye evidencia de una ejecución previa.

## Descripción y alcance

Ruta Segura es un prototipo para que estudiantes consulten paradas y horarios de buses de un campus ficticio.  
Muestra seis paradas de tres rutas, un buscador y un aviso sobre el último bus de la noche.  
Todos los nombres, rutas y horarios son inventados y se incluyen directamente en `index.html`.  
El alcance excluye transporte real, cuentas de usuarias, datos personales, bases de datos, mapas interactivos y dominios propios.

### Direcciones del proyecto

| Recurso | Dirección prevista | Estado |
|---|---|---|
| Repositorio público | [github.com/nayels23/ruta-segura](https://github.com/nayels23/ruta-segura) | PENDIENTE: crear o verificar |
| GitHub Pages | [nayels23.github.io/ruta-segura/](https://nayels23.github.io/ruta-segura/) | PENDIENTE: publicar y probar |
| Sitio en AWS | Registrar aquí la Elastic IP cuando se asigne | PENDIENTE |

La palabra «segura» pertenece al nombre del proyecto educativo. Los datos ficticios no sirven para elegir un recorrido real ni garantizan condiciones de seguridad de un lugar.

## Arquitectura

![Diagrama de Ruta Segura: los cambios pasan por Pull Request y pruebas; GitHub Pages se publica automáticamente desde main; Blue y Green descargan tags y reciben tráfico mediante una Elastic IP; CloudWatch supervisa Blue y avisa por correo mediante SNS.](docs/arquitectura.svg)

[Fuente editable del diagrama en Mermaid](docs/arquitectura.mmd).

Los cambios entran por una rama y un Pull Request con autorrevisión. GitHub Actions ejecuta las pruebas; tras integrar en `main`, vuelve a comprobar el código y publica únicamente `index.html` en GitHub Pages. La publicación depende de que las pruebas terminen correctamente.

AWS se prepara por separado: al crear cada instancia, su script de **User data** instala Apache y descarga una versión identificada por un tag de GitHub. Blue utiliza `v1.0`; Green utiliza `v2.0`. La Elastic IP apunta a **una instancia a la vez**. Cambiar su asociación dirige el tráfico a Green; reasociarla a Blue permite practicar el rollback.

La alarma de CloudWatch observa **Blue** y envía avisos mediante SNS al correo cuya suscripción se confirme. Este flujo no convierte la publicación en EC2 en un despliegue automático de GitHub Actions.

### Archivos del repositorio

| Archivo o carpeta | Propósito |
|---|---|
| `index.html` | Sitio autónomo con HTML, CSS, JavaScript y datos ficticios |
| `pruebas.sh` | Verificaciones del sitio y detección de patrones de claves |
| `.github/workflows/ci.yml` | Pruebas y despliegue a GitHub Pages |
| `.gitignore` | Exclusiones para archivos locales que no deben versionarse |
| `.gitattributes` | Convenciones de finales de línea |
| `docs/arquitectura.mmd` | Fuente editable del diagrama |
| `docs/arquitectura.svg` | Diagrama vectorial visible en este README |
| `docs/capturas/` | Evidencia real de ejecución; inicialmente contiene las instrucciones |

## Cómo usarlo y ejecutar las pruebas

Para verlo localmente, abre `index.html` con el navegador. No requiere instalar bibliotecas ni iniciar un servidor de aplicación.

En **Git Bash**, desde la carpeta del repositorio:

```bash
bash pruebas.sh
```

Comprueba también en el navegador que se vea la tabla, que buscar una parada filtre los resultados y que el aviso del último bus sea legible en celular. El resultado automático debe corresponder a una ejecución real; no sustituye esta revisión visual.

Las comprobaciones del reto incluyen la existencia de `index.html`, su título, el nombre Ruta Segura, al menos cinco filas con `class="parada"` y la búsqueda de patrones de claves de AWS. Conservar una parada por fila de HTML evita confundir el conteo de líneas con el número de paradas. Una búsqueda por patrón ayuda a detectar errores concretos, pero no demuestra que todo tipo de secreto esté ausente.

## Cómo publicar en GitHub Pages

1. Crea `ruta-segura` como repositorio **público**, con un README inicial, bajo `nayels23`. No agregues otras personas con permiso de escritura.
2. Protege `main` para que los cambios entren mediante Pull Request. **No exijas una aprobación de otra persona:** este reto es individual. Cada PR sí debe tener tu comentario de autorrevisión y sus pruebas aprobadas.
3. En **Settings → Pages → Build and deployment**, selecciona **GitHub Actions** como fuente.
4. Clona el repositorio y crea la primera rama:

```bash
git clone https://github.com/nayels23/ruta-segura.git
cd ruta-segura
git switch -c feature/sitio-base
```

Copia dentro de esa carpeta el contenido preparado para el repositorio, incluido `.github`, y reemplaza el README inicial con este documento. Después ejecuta:

```bash
bash pruebas.sh
git add index.html pruebas.sh .github .gitignore .gitattributes README.md docs
git commit -m "feat: agrega sitio base y pipeline de Ruta Segura"
git push -u origin feature/sitio-base
```

5. Abre el PR hacia `main`. Revisa **Files changed**, deja un comentario con qué cambió, cómo lo comprobaste y cualquier pendiente. Integra únicamente cuando el job `pruebas` esté en verde.
6. El push resultante a `main` activa el job `desplegar`. Confirma la ejecución completa y abre la dirección de Pages indicada arriba. Si se configura una aprobación manual en el entorno `github-pages`, aprueba esa ejecución para que continúe; esa aprobación es un extra, no viene activada por el archivo YAML.
7. Cuando el check `pruebas` ya exista en GitHub, puedes seleccionarlo como comprobación obligatoria de la regla de `main`.

El workflow ejecuta pruebas en cada push y en los PR destinados a `main`. El despliegue requiere un **push a `main`** y depende del resultado de las pruebas. Un push a una rama o a un tag no publica el sitio. El artefacto de Pages contiene solamente `index.html`; la documentación permanece en el repositorio.

## Versiones y tags

| Tag previsto | Parada de ejemplo | Horario de Biblioteca Central | Estado |
|---|---|---|---|
| `v1.0` | Versión inicial | 18:30 | PENDIENTE: crear tras integrar la primera versión |
| `v2.0` | Horarios corregidos | 18:45 | PENDIENTE: cambiar mediante PR y crear el tag |

El sitio inicial del paquete corresponde a la versión 1. **Un texto de versión en la página no crea un tag de Git.**

Tras integrar el PR de la primera versión y comprobar el pipeline:

```bash
git switch main
git pull --ff-only origin main
git tag -a v1.0 -m "Ruta Segura v1.0: horarios iniciales"
git push origin v1.0
```

Para la versión 2, crea una rama nueva, cambia el horario de Biblioteca Central de 18:30 a 18:45 y actualiza los indicadores de versión que correspondan. Ejecuta las pruebas, abre y autorrevisa el PR, y espera a que se integre con CI verde. Solo después:

```bash
git switch main
git pull --ff-only origin main
git tag -a v2.0 -m "Ruta Segura v2.0: horarios corregidos"
git push origin v2.0
```

También se pueden crear los tags desde **Releases → Create a new release**, seleccionando el commit correcto. Usa un método u otro; no intentes recrear un tag que ya existe. Conserva ambos tags para que las versiones sean reproducibles.

## Cómo desplegar en EC2 sin abrir SSH

Primero verifica en la cuenta asignada qué tipo de instancia y recursos cubre el programa del curso. `t2.micro` o `t3.micro` deben ser elegibles **en esa cuenta**; una etiqueta de tipo de instancia no garantiza por sí sola costo cero. Considera también las direcciones IPv4, el almacenamiento y el monitoreo.

1. Comprueba que `v1.0` ya esté publicado en GitHub. Debe existir **antes** de que Blue lo descargue.
2. Lanza Blue con Amazon Linux y un nombre con tus iniciales, por ejemplo `ruta-segura-blue-NG`.
3. Usa un Security Group cuyo acceso entrante sea únicamente **HTTP, TCP 80, desde Internet**. No se necesita abrir SSH para este método.
4. En **Advanced details → User data**, pega el script de Blue. El paquete de acompañamiento incluye `aws/userdata-blue.sh` y `aws/userdata-green.sh` fuera de esta carpeta del repositorio; consulta allí la guía principal para los pasos de consola y las validaciones adicionales.
5. Espera a que termine la inicialización. Verifica el sitio por la IP pública de Blue, asigna la Elastic IP y vuelve a probar utilizando esa dirección.

Este es un bloque mínimo de referencia para **User data** de Blue, ejecutado como `root` durante el arranque inicial:

```bash
#!/bin/bash
set -euo pipefail

yum install -y httpd
curl --fail --location --retry 3 --connect-timeout 10 --max-time 120 \
  https://raw.githubusercontent.com/nayels23/ruta-segura/v1.0/index.html \
  --output /tmp/ruta-segura-index.html
test -s /tmp/ruta-segura-index.html
grep -q 'Ruta Segura' /tmp/ruta-segura-index.html
install -m 0644 /tmp/ruta-segura-index.html /var/www/html/index.html
systemctl enable --now httpd
```

La opción `--fail` evita aceptar un error HTTP como si fuera el sitio correcto. Si el tag aún no existe o falla la descarga, revisa la inicialización y el tag antes de continuar. Los scripts de User data normalmente se ejecutan al primer arranque; editar su contenido no significa que se vuelvan a ejecutar de inmediato.

Para Green, espera a que exista **`v2.0`**, lanza `ruta-segura-green-NG` con el mismo Security Group y usa el script de Green. El bloque equivalente descarga la URL que contiene `/v2.0/index.html`. Comprueba el horario 18:45 en su IP propia **antes de mover la Elastic IP**.

### Cambio y rollback

1. Guarda evidencia de Blue mostrando 18:30 mediante la Elastic IP.
2. Reasocia **la misma Elastic IP** a Green y verifica 18:45 en la misma dirección.
3. Practica el rollback reasociándola a Blue; comprueba que vuelve 18:30.
4. Devuelve la asociación a Green y deja documentado el estado final.

Mantén ambas instancias disponibles durante la demostración. El cambio de asociación puede tardar unos segundos; Blue-Green reduce la interrupción y facilita volver atrás, pero este ejercicio no demuestra una garantía absoluta de cero interrupciones de todas las conexiones.

## Seguridad y monitoreo

### Tabla de seguridad

| Control | Diseño o acción requerida | Estado y evidencia de este reto |
|---|---|---|
| 2FA de GitHub | Mantenerla activa en la cuenta de la autora | PENDIENTE de reconfirmar y documentar para este reto; se reportó activada en el laboratorio previo |
| 2FA de AWS | Verificar MFA/2FA según el acceso asignado por el curso | PENDIENTE; no se afirma que esté activada |
| Acceso al repositorio | Solo la autora con escritura; cambios a `main` por PR | PENDIENTE de configurar en GitHub |
| Revisión y checks | Comentario de autorrevisión y pruebas verdes en cada PR | PENDIENTE de generar evidencia |
| Puerto entrante en EC2 | TCP 80 desde Internet para el sitio HTTP; sin SSH en este método | PENDIENTE de configurar y capturar el Security Group |
| Credenciales en el código | No incluir llaves, contraseñas ni tokens | PENDIENTE de comprobación en el repositorio y su historial reales |
| GitHub Secrets | Usarlos solo si un paso futuro necesita un secreto; este sitio público no necesita una llave API propia | No se requieren secretos de aplicación en el diseño actual |
| `GITHUB_TOKEN` | `contents: read` para pruebas; `pages: write` e `id-token: write` en el job de despliegue | Definido en `ci.yml`; PENDIENTE de ejecutar en GitHub |
| Transporte | Pages con HTTPS; el ejercicio en EC2 usa HTTP en puerto 80 | PENDIENTE de verificar ambos sitios; EC2 no tiene TLS configurado por este diseño |

Ejecuta `bash pruebas.sh` antes de cada PR. La revisión de historial que propone el reto es:

```bash
git log -p -S "AKIA"
```

Si no encuentra coincidencias, eso solo informa sobre ese patrón. Una credencial real filtrada debe revocarse o rotarse y reportarse a la facilitadora; borrarla del archivo actual no la elimina del historial.

### Alarma de CloudWatch

**Estado: PENDIENTE.** Crear una alarma sobre la instancia **Blue**, con la métrica `StatusCheckFailed` y umbral **mayor o igual a 1 durante cinco minutos**. Una configuración que expresa cinco minutos consecutivos usa un período de un minuto y cinco puntos de cinco por encima del umbral. Asociar la acción de alarma a un tema SNS con la suscripción por correo confirmada.

Antes de dar por terminado este paso, verificar el estado real **OK**, confirmar el correo y guardar una captura. Un estado `INSUFFICIENT_DATA` recién creada la alarma todavía no satisface esa evidencia.

Esta alarma comprueba el estado de Blue; **no verifica la respuesta HTTP del sitio ni supervisa automáticamente Green** cuando la Elastic IP cambia de instancia. Documentar ese límite. La comprobación HTTP programada es un extra independiente y no está configurada en el workflow base.

| Dato de monitoreo | Valor real |
|---|---|
| ID de la instancia Blue | PENDIENTE |
| Nombre de la alarma | PENDIENTE |
| Región AWS | PENDIENTE |
| Correo suscrito | PENDIENTE de confirmar; no es necesario publicarlo en el repositorio |
| Captura en estado OK | PENDIENTE |

## Plan de Pull Requests y evidencias

El reto exige **al menos tres PR**, cada uno con comentario de autorrevisión. Se proponen cuatro para registrar también las evidencias que solo existen después del despliegue.

- [ ] **PR 1 — `feature/sitio-base`:** sitio inicial, pruebas, pipeline y README. Revisar Files changed, comentar y fusionar con CI verde. Crear `v1.0` después del merge.
- [ ] **PR 2 — `docs/infraestructura-blue`:** diagrama, configuración documentada, seguridad, insignia y capturas reales de Blue y la alarma. Comentar la autorrevisión y fusionar con CI verde.
- [ ] **PR 3 — `mejora/horarios-v2`:** modificar el horario de Biblioteca Central a 18:45 y los indicadores de versión. Autorrevisión, pruebas y merge. Crear `v2.0` después.
- [ ] **PR 4 — `docs/entrega-final`:** incorporar pruebas visuales del cambio y rollback, enlaces reales y aprendizajes. Autorrevisión y merge con CI verde.
- [ ] Confirmar ambos tags en GitHub y sus versiones correctas.
- [ ] Confirmar Pages y Elastic IP funcionando antes del Demo Day.
- [ ] Reemplazar los estados PENDIENTE únicamente cuando exista comprobación real.

Una autorrevisión puede responder: **¿qué cambió?, ¿cómo lo comprobé?, ¿queda algún pendiente?** El comentario debe reflejar lo que de verdad se revisó; no es una aprobación formal de otra persona.

Las capturas aún están pendientes. Sigue la lista de [evidencia requerida y nombres sugeridos](docs/capturas/LEEME.md). No agregues imágenes simuladas como prueba de ejecución.

## Decisiones y aprendizajes

### Decisiones propuestas

- Un único `index.html` mantiene sencilla la descarga por tag y permite que Pages y EC2 sirvan la misma versión sin rutas adicionales de CSS o JavaScript.
- Los datos ficticios viven directamente en HTML para cumplir el MVP. El buscador y el aviso del último bus añaden utilidad sin incorporar una base de datos.
- La revisión por PR deja trazabilidad de los cambios; los tags identifican las dos versiones de la demostración.
- User data instala el servidor sin abrir un puerto SSH. La descarga comprueba errores HTTP antes de instalar la página.
- El artefacto de Pages contiene solo el sitio; las capturas y la documentación se consultan en GitHub.
- La Elastic IP mantiene una dirección de entrada durante el cambio entre instancias. Blue se conserva para practicar rollback.

### Aprendizajes por completar después de ejecutar

| Pregunta | Respuesta de la autora |
|---|---|
| ¿Qué fue lo más retador y cómo lo resolví? | PENDIENTE |
| ¿Qué prueba detectó un error durante el trabajo? | PENDIENTE; registrar solo si ocurrió |
| ¿Qué comprobé antes de cambiar el tráfico a Green? | PENDIENTE |
| ¿Cuánto tardó mi cambio y rollback observado? | PENDIENTE |
| ¿Qué limitaciones encontré en la alarma y el despliegue? | PENDIENTE |
| ¿Qué mejoraría en una siguiente versión? | PENDIENTE |

## Demo Day y cierre

La presentación dura **cuatro minutos**, más **un minuto de preguntas**: problema 30 s; arquitectura y pipeline 60 s; demo 90 s; seguridad y monitoreo 30 s; aprendizajes 30 s. Prepara las pestañas y la evidencia antes de comenzar; la ejecución de un workflow puede tardar más que el tiempo reservado para mostrarlo.

**Después del Demo Day**, realiza el cierre indicado por el curso:

- [ ] Terminar Blue y Green y comprobar el estado `Terminated`.
- [ ] Desasociar y liberar la Elastic IP; comprobar que ya no quede asignada al proyecto.
- [ ] Borrar la alarma de CloudWatch del proyecto.
- [ ] Revisar que no queden recursos del proyecto sin uso, respetando los recursos ajenos de la cuenta compartida.
- [ ] Guardar la evidencia real del cierre y registrar la fecha.
- [ ] Actualizar este README para indicar que la dirección de AWS ya no estará disponible después de liberar los recursos.

**Fecha de cierre y evidencia:** PENDIENTE.
