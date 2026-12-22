# PR0201 - Servidor FTP con vsftpd

**Alumnos:** Gabriela Martinez - Jorge Celeiro 
**Proyecto:** PR0201 - Configuración y administración de un servidor FTP  
**Sistema operativo:** Ubuntu Server 24.04  
**Servidor FTP:** vsftpd

## 1. Descripción del proyecto

Esta práctica consiste en instalar, configurar y administrar un servidor FTP utilizando **vsftpd** en Ubuntu Server.

El objetivo es permitir el acceso a diferentes usuarios con distintos niveles de permisos, controlar las transferencias de archivos y comprobar la seguridad mediante pruebas desde la terminal y FileZilla.

## 2. Entorno de trabajo

- Máquina virtual: VirtualBox.
- Sistema operativo: Ubuntu Server 24.04.
- Servidor FTP: vsftpd.
- Cliente FTP: FileZilla en Windows.
- Dirección IP del servidor: `192.168.56.106`.
- Conexión mediante red Host-only.

## 3. Usuarios y permisos

Se han creado tres grupos y tres usuarios con permisos diferenciados:

| Usuario | Grupo | Permisos |
|---|---|---|
| `admin_web` | `ftp_admins` | Lectura, escritura, creación y eliminación de archivos en `/var/www/html`. |
| `editor_web` | `ftp_editores` | Lectura y escritura dentro de su directorio FTP. |
| `invitado_ftp` | `ftp_invitados` | Solo lectura en el directorio público. |

### Directorios configurados

- Administrador: `/var/www/html`
- Editor: `/home/editor_web/ftp`
- Invitado: `/srv/ftp/publico`

Los usuarios editor e invitado tienen restringido el acceso mediante chroot.

## 4. Configuración del servidor FTP

El servidor se ha configurado mediante el archivo:

`/etc/vsftpd.conf`

Entre las principales opciones configuradas se encuentran:

- Deshabilitación del acceso anónimo.
- Activación de usuarios locales.
- Permisos de escritura para los usuarios autorizados.
- Configuración de jaulas chroot.
- Transferencias en modo ASCII y binario.
- Banner personalizado de bienvenida.
- Modo pasivo con rango de puertos del 30000 al 30009.

## 5. Seguridad y firewall

Se ha configurado UFW para permitir los servicios y puertos necesarios:

- SSH: puerto 22.
- FTP: puertos 20 y 21.
- Modo pasivo: puertos 30000-30009.

El acceso anónimo está deshabilitado y cada usuario dispone únicamente de los permisos correspondientes a su perfil.

## 6. Pruebas realizadas

Se han realizado pruebas desde la terminal de Ubuntu y desde FileZilla:

- Comprobación del estado del servicio vsftpd.
- Comprobación de puertos.
- Verificación de grupos y permisos.
- Rechazo del acceso anónimo.
- Comprobación del banner personalizado.
- Transferencias en modo ASCII.
- Transferencias en modo binario y comparación MD5.
- Acceso y operaciones del administrador.
- Acceso restringido y operaciones del editor.
- Acceso de solo lectura del invitado.
- Comprobación de las restricciones de escritura y borrado del invitado.

## 7. Estructura del repositorio

```text
PR0201-Gabriela-Martinez/
├── README.md
├── CHECKLIST.md
├── .gitignore
├── images/
│   ├── 01-estado-servicio.png
│   ├── 02-puertos.png
│   ├── ...
│   └── 17-invitado-bloqueo-borrado.png
└── scripts/
    ├── ftp-install.sh
    └── .env.example
```

La carpeta `images` contiene las capturas de las pruebas realizadas y `scripts` contiene los archivos de instalación y configuración.

## 8. Instalación

El script de instalación se encuentra en la carpeta `scripts/ftp-install.sh`.

Para ejecutarlo en Ubuntu Server, primero hay que acceder a la carpeta `scripts` y después ejecutar:

```bash
cd scripts
chmod +x ftp-install.sh
sudo ./ftp-install.sh
```

El script instala y configura vsftpd, crea los grupos y usuarios, establece los directorios y permisos y configura el firewall.

Las contraseñas se establecen por separado mediante el comando `passwd` para cada usuario. No se incluyen contraseñas reales en el repositorio.

## 9. Conclusión

La práctica ha permitido instalar y configurar un servidor FTP funcional, administrar usuarios con diferentes niveles de permisos y comprobar las restricciones de acceso y transferencia de archivos.

Las pruebas realizadas permiten verificar el funcionamiento del servicio y la correcta diferenciación de permisos entre administrador, editor e invitado.
