#!/bin/bash
set -e

echo "=== PR0201 - Servidor FTP de Gabriela Martinez ==="

# Comprobar que se ejecuta como administrador
if [ "$EUID" -ne 0 ]; then
    echo "Ejecuta el script con sudo."
    exit 1
fi

# Instalar los paquetes necesarios
apt update
apt install vsftpd ufw -y

# Crear los grupos
for grupo in ftp_admins ftp_editores ftp_invitados; do
    getent group "$grupo" >/dev/null || groupadd "$grupo"
done

# Crear los usuarios si no existen
id admin_web >/dev/null 2>&1 || useradd -M -d /var/www/html -s /bin/bash admin_web
id editor_web >/dev/null 2>&1 || useradd -M -d /home/editor_web/ftp -s /bin/bash editor_web
id invitado_ftp >/dev/null 2>&1 || useradd -M -d /srv/ftp/publico -s /bin/bash invitado_ftp

# Asignar directorios personales y grupos
usermod -d /var/www/html -s /bin/bash -aG ftp_admins admin_web
usermod -d /home/editor_web/ftp -s /bin/bash -aG ftp_editores editor_web
usermod -d /srv/ftp/publico -s /bin/bash -aG ftp_invitados invitado_ftp

# Preparar directorio del administrador
mkdir -p /var/www/html
chown root:ftp_admins /var/www/html
chmod 2775 /var/www/html

# Preparar directorio del editor
mkdir -p /home/editor_web/ftp
chown editor_web:ftp_editores /home/editor_web/ftp
chmod 755 /home/editor_web/ftp

# Preparar directorio público del invitado
mkdir -p /srv/ftp/publico
chown root:root /srv/ftp/publico
chmod 755 /srv/ftp/publico

# Crear archivos de ejemplo para el invitado
echo "Bienvenida al servidor FTP de Gabriela Martinez" > /srv/ftp/publico/bienvenida.txt
echo "<h1>Archivo público de prueba</h1>" > /srv/ftp/publico/ejemplo.html
chmod 644 /srv/ftp/publico/*

# Crear lista de usuarios excluidos del chroot
echo "admin_web" > /etc/vsftpd.chroot_list
chmod 600 /etc/vsftpd.chroot_list

# Guardar copia de la configuración anterior
if [ -f /etc/vsftpd.conf ]; then
    cp /etc/vsftpd.conf /etc/vsftpd.conf.copia
fi

# Configurar vsftpd
cat > /etc/vsftpd.conf <<'EOF'
listen=YES
listen_ipv6=NO
anonymous_enable=NO
local_enable=YES
write_enable=YES
local_umask=022
dirmessage_enable=YES
use_localtime=YES
xferlog_enable=YES
connect_from_port_20=YES
chroot_local_user=YES
allow_writeable_chroot=YES
chroot_list_enable=YES
chroot_list_file=/etc/vsftpd.chroot_list
ascii_upload_enable=YES
ascii_download_enable=YES
ftpd_banner=Bienvenida al servidor FTP de Gabriela Martinez - PR0201
pasv_enable=YES
pasv_min_port=30000
pasv_max_port=30009
pasv_address=192.168.56.106
EOF

# Configurar el cortafuegos
ufw allow OpenSSH
ufw allow 20/tcp
ufw allow 21/tcp
ufw allow 30000:30009/tcp
ufw --force enable

# Activar el servidor FTP
systemctl enable vsftpd
systemctl restart vsftpd

echo ""
echo "=== CONFIGURACION COMPLETADA ==="
echo "Usuarios creados: admin_web, editor_web, invitado_ftp"
echo "Grupos creados: ftp_admins, ftp_editores, ftp_invitados"
echo "Servidor FTP: 192.168.56.106"
echo "Puerto: 21"
echo "Rango pasivo: 30000-30009"
echo ""
echo "IMPORTANTE: establece ahora las tres contraseñas con passwd."
