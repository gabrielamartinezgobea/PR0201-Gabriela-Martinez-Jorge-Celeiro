# CHECKLIST - Práctica PR0201

**Alumnos:** Gabriela Martinez - Jorge Celeiro
**Sistema operativo:** Ubuntu Server 24.04  
**Servidor FTP:** vsftpd  
**IP del servidor:** 192.168.56.106

## 1. Instalación y configuración

- [x] Instalación del servidor vsftpd.
- [x] Servicio activo y en ejecución.
- [x] Comprobación de puertos.
- [x] Configuración del banner personalizado.
- [x] Desactivación del acceso anónimo.
- [x] Configuración del modo ASCII.
- [x] Configuración del modo binario.
- [x] Configuración del modo pasivo.
- [x] Configuración de firewall UFW.

## 2. Usuarios, grupos y permisos

- [x] Creación de los grupos ftp_admins, ftp_editores y ftp_invitados.
- [x] Creación de los usuarios admin_web, editor_web e invitado_ftp.
- [x] Configuración de permisos del administrador.
- [x] Configuración de permisos del editor.
- [x] Configuración de permisos de solo lectura del invitado.
- [x] Configuración de jaulas chroot para editor e invitado.

## 3. Pruebas desde terminal

- [x] Estado del servicio FTP.
- [x] Comprobación de puertos.
- [x] Verificación de grupos y permisos.
- [x] Rechazo de acceso anónimo.
- [x] Comprobación del banner.
- [x] Transferencia en modo ASCII.
- [x] Transferencia en modo binario y comprobación MD5.

## 4. Pruebas con FileZilla

- [x] Acceso del administrador.
- [x] Subida, creación, renombrado y eliminación de archivos como administrador.
- [x] Acceso restringido del editor mediante chroot.
- [x] Subida y descarga de archivos como editor.
- [x] Eliminación de archivos como editor.
- [x] Acceso restringido del invitado mediante chroot.
- [x] Lectura y descarga de archivos como invitado.
- [x] Bloqueo de escritura y creación de carpetas para el invitado.
- [x] Bloqueo de borrado y renombrado para el invitado.

## 5. Evidencias

| Captura | Descripción |
|---|---|
| 01-estado-servicio.png | Servicio vsftpd activo |
| 02-puertos.png | Puertos de escucha |
| 03-grupos-permisos.png | Grupos y permisos |
| 04-anonimo-bloqueado.png | Acceso anónimo rechazado |
| 05-banner.png | Banner personalizado |
| 06-modo-ascii.png | Transferencia ASCII |
| 07-modo-binario.png | Transferencia binaria y MD5 |
| 08-admin-login.png | Acceso del administrador |
| 09-admin-subida.png | Subida de archivos y creación de carpeta |
| 10-admin-borrado.png | Renombrado y eliminación |
| 11-editor-chroot.png | Restricción chroot del editor |
| 12-editor-escritura.png | Subida y descarga del editor |
| 13-editor-borrado.png | Eliminación del editor |
| 14-invitado-chroot.png | Restricción chroot del invitado |
| 15-invitado-lectura.png | Lectura y descarga del invitado |
| 16-invitado-bloqueo-escritura.png | Bloqueo de escritura |
| 17-invitado-bloqueo-borrado.png | Bloqueo de borrado y renombrado |

## 6. Archivos del repositorio

- [x] README.md con documentación del proyecto.
- [x] CHECKLIST.md con requisitos y evidencias.
- [x] Carpeta images con las capturas.
- [x] Script de instalación definitivo.
- [x] Archivo .env.example.
- [x] Archivo .gitignore para excluir .env.

## 7. Pendiente de revisión final

- [x] Comprobar el contenido definitivo del script.
- [x] Revisar que todas las capturas estén correctamente subidas.
- [x] Revisar el repositorio completo antes de compartirlo.
