
# Ruta Segura

**Autora:** Nayeli G. · GitHub: [nayels23](https://github.com/nayels23)

[![CI/CD](https://img.shields.io/badge/CI%2FCD-pendiente-lightgrey)](#)

Despliegue web estático de **Ruta Segura** en AWS EC2 (`us-east-1`) con estrategia Blue/Green.

## Arquitectura y acceso
- **Elastic IP activa:** `http://32.201.152.65` (asignación: `eipalloc-0948d2dc0fa633f49`)
- **Instancia Blue (`v1.0`):** `ruta-segura-blue-NM` (`i-0bbb25897a97cd4f0`) — Amazon Linux 2023 + `httpd`
- **Instancia Green (`v2.0`):** pendiente de desplegar
- **Security Group:** `sg-0a3602a7667d3a6b2` (`ruta-segura-ng`) — HTTP `80/tcp` abierto a `0.0.0.0/0` (SSH `22/tcp` solo temporal y restringido a mi IP durante configuración; se cierra antes de la entrega final)

## Seguridad
| Control | Estado / Detalle |
| :--- | :--- |
| 2FA en GitHub / AWS | Activo |
| Secretos en repo | Sin credenciales en código ni historial (`git log -p -S "AKIA"` verificado) |
| Puertos expuestos | Solo `80/tcp` en entrega final |

## Despliegue rápido (EC2)
```bash
sudo dnf install -y httpd
sudo systemctl start httpd && sudo systemctl enable httpd
sudo curl -o /var/www/html/index.html [https://raw.githubusercontent.com/nayels23/ruta-segura/v1.0/index.html](https://raw.githubusercontent.com/nayels23/ruta-segura/v1.0/index.html)
