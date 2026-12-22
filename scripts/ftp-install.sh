#!/bin/bash

# Instalacion y configuracion del servidor FTP
# Practica PR0201 - Gabriela Martinez

set -e

# Comprobar que el script se ejecuta como administrador
if [ "$EUID" -ne 0 ]; then
    echo "Ejecuta este script con sudo."
    exit 1
fi

echo "=== INSTALACION DEL SERVIDOR FTP PR0201 ==="

# 1. Instalar paquetes
apt update
apt install -y vsftpd ufw

# 2. Crear grupos
groupadd -f ftp_admins
groupadd -f ftp_editores
groupadd -f ftp_invitados

# 3. Crear usuarios si no existen
if ! id admin_web &>/dev/null; then
    useradd -m -s /bin/bash -g ftp_admins admin_web
fi

if ! id editor_web &>/dev/null; then
    useradd -m -s /bin/bash -g ftp_editores editor_web
fi

if ! id invitado_ftp &>/dev/null; then
    useradd -m -s /bin/bash -g ftp_invitados invitado_ftp
fi

# Asegurar los grupos principales
usermod -g ftp_admins admin_web
usermod -g ftp_editores editor_web
usermod -g ftp_invitados invitado_ftp

# 4. Crear directorios
mkdir -p /var/www/html
mkdir -p /home/editor_web/ftp
mkdir -p /srv/ftp/publico

# 5. Configurar directorio del administrador
chown -R admin_web:ftp_admins /var/www/html
chmod -R 775 /var/www/html
chmod 2775 /var/www/html

# 6. Configurar directorio del editor
usermod -d /home/editor_web/ftp editor_web
chown -R editor_web:ftp_editores /home/editor_web/ftp
chmod 755 /home/editor_web/ftp

# 7. Configurar directorio del invitado
usermod -d /srv/ftp/publico invitado_ftp
chown root:root /srv/ftp/publico
chmod 755 /srv/ftp/publico

echo "Bienvenido al directorio publico del servidor FTP." > /srv/ftp/publico/bienvenida.txt
echo "<h1>Ejemplo de pagina web</h1>" > /srv/ftp/publico/ejemplo.html

chown root:root /srv/ftp/publico/bienvenida.txt
chown root:root /srv/ftp/publico/ejemplo.html
chmod 644 /srv/ftp/publico/bienvenida.txt
chmod 644 /srv/ftp/publico/ejemplo.html

# 8. Configurar excepcion chroot del administrador
echo "admin_web" > /etc/vsftpd.chroot_list

# 9. Configurar vsftpd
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

# 10. Configurar firewall
ufw allow OpenSSH
ufw allow 20/tcp
ufw allow 21/tcp
ufw allow 30000:30009/tcp
ufw --force enable

# 11. Activar y reiniciar el servicio
systemctl enable vsftpd
systemctl restart vsftpd

echo ""
echo "=== INSTALACION FINALIZADA ==="
echo "Recuerda establecer las contrasenas de los usuarios con:"
echo "sudo passwd admin_web"
echo "sudo passwd editor_web"
echo "sudo passwd invitado_ftp"
echo ""
echo "Servidor FTP configurado para PR0201."
