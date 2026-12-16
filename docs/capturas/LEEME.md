# Capturas reales del reto

**Estado inicial: PENDIENTE.** Esta carpeta no contiene pruebas de que GitHub o AWS ya estén configurados. Agrega aquí las capturas de tu ejecución cuando cada paso termine y comprueba que correspondan al repositorio y a los recursos de Ruta Segura.

Los nombres siguientes son sugerencias para mantener orden; el reto no impone estos nombres exactos. Puedes combinar evidencias legibles en una misma captura cuando muestre claramente lo necesario.

| Nombre recomendado | Qué debe mostrar | Estado |
|---|---|---|
| `01-repositorio.png` | Repositorio público `nayels23/ruta-segura` y sus archivos | PENDIENTE |
| `02-proteccion-main.png` | Regla de `main`: cambios por PR; sin aprobación obligatoria de otra persona | PENDIENTE |
| `03-pr-sitio-base.png` | PR inicial, comentario de autorrevisión y checks aprobados | PENDIENTE |
| `04-pipeline-verde.png` | Ejecución real con pruebas y despliegue de Pages correctos | PENDIENTE |
| `05-pages.png` | Sitio abierto en la dirección real de GitHub Pages | PENDIENTE |
| `06-tags.png` | Tags `v1.0` y `v2.0` una vez que ambos existan | PENDIENTE |
| `07-security-group.png` | Reglas entrantes del SG: HTTP 80 y sin SSH abierto a Internet | PENDIENTE |
| `08-blue-v1.png` | Blue mostrando Biblioteca Central a las 18:30 y la versión inicial | PENDIENTE |
| `09-alarma-ok.png` | Alarma de Blue en estado OK; nombre y métrica identificables | PENDIENTE |
| `10-suscripcion-confirmada.png` | Suscripción de SNS confirmada, ocultando el correo si vas a publicar la imagen | PENDIENTE |
| `11-pr-documentacion.png` | PR de infraestructura/documentación, autorrevisión y checks | PENDIENTE |
| `12-pr-horarios-v2.png` | PR que cambia 18:30 a 18:45, autorrevisión y checks | PENDIENTE |
| `13-green-antes-del-cambio.png` | Green por su IP propia mostrando 18:45 antes de mover la Elastic IP | PENDIENTE |
| `14-elastic-ip-v2.png` | La Elastic IP mostrando v2 después del cambio | PENDIENTE |
| `15-rollback-v1.png` | La misma Elastic IP mostrando v1 después de volver a Blue | PENDIENTE |
| `16-green-final.png` | La misma Elastic IP nuevamente en Green después de la práctica | PENDIENTE |
| `17-pr-evidencia-final.png` | PR de evidencia final con comentario de autorrevisión y checks | PENDIENTE |
| `18-cierre-instancias.png` | Después del Demo Day: las dos EC2 en estado Terminated | PENDIENTE |
| `19-cierre-elastic-ip.png` | Después del Demo Day: IP del proyecto liberada | PENDIENTE |
| `20-cierre-alarma.png` | Después del Demo Day: alarma del proyecto eliminada | PENDIENTE |

## Antes de subir una captura

- Usa una captura de pantalla real y actual. No sustituyas el resultado con una imagen simulada ni cambies el contenido para aparentar que un paso funcionó.
- Mantén visibles los datos que permiten verificar el paso: estado, recurso o repositorio relevante, versión u horario cuando corresponda.
- No publiques llaves, tokens, contraseñas, códigos de recuperación ni códigos QR de 2FA. La evidencia de 2FA puede mostrar que está activa, sin revelar sus métodos de recuperación.
- Si ocultas información personal como un correo, recorta o tapa únicamente ese dato; conserva el resultado que se está demostrando.
- No fotografíes recursos ajenos de una cuenta compartida. Identifica los propios por los nombres con tus iniciales.
- Una insignia rota o una captura con `INSUFFICIENT_DATA` no demuestra un pipeline verde ni una alarma OK.
- Incluye las imágenes mediante un PR, comenta tu autorrevisión y actualiza los pendientes del README solo después de verificarlos.

## Nota breve para acompañar cada evidencia

Anota la fecha, qué acción hiciste, qué resultado observaste y a qué fase pertenece. Para el cambio y rollback, aclara que utilizaste **la misma Elastic IP** y que cambió su asociación entre Blue y Green.

El repositorio debe contener al menos tres PR con autorrevisión. El plan de cuatro PR permite añadir evidencia obtenida después del despliegue sin presentar como ejecutadas acciones que todavía están pendientes.
