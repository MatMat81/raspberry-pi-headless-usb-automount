#!/bin/bash
# USB Auto-Mount Installation für Raspberry Pi Bookworm headless
# Mat's PLC Systems

echo "=== USB Auto-Mount Installation ==="
echo ""

# Prüfen ob als root
if [ "$EUID" -ne 0 ]; then 
   echo "Bitte als root ausführen: sudo bash install.sh"
   exit 1
fi

# Pakete installieren
echo "1. Installiere benötigte Pakete..."
apt update
apt install -y udisks2 exfat-fuse exfatprogs

# udev-Regel installieren
echo "2. Installiere udev-Regel..."
cp 99-usb-automount.rules /etc/udev/rules.d/
chmod 644 /etc/udev/rules.d/99-usb-automount.rules

# Mount-Script installieren
echo "3. Installiere Mount-Script..."
cp usb-mount.sh /usr/local/bin/
chmod +x /usr/local/bin/usb-mount.sh

# Cleanup-Service installieren
echo "4. Installiere Cleanup-Service..."
cp usb-mount-cleanup.service /etc/systemd/system/
chmod 644 /etc/systemd/system/usb-mount-cleanup.service

# Polkit-Regel installieren
echo "5. Installiere Polkit-Regel..."
mkdir -p /etc/polkit-1/localauthority/50-local.d/
cp 10-udisks2.pkla /etc/polkit-1/localauthority/50-local.d/
chmod 644 /etc/polkit-1/localauthority/50-local.d/10-udisks2.pkla

# Services aktivieren und neuladen
echo "6. Aktiviere Services..."
udevadm control --reload-rules
systemctl daemon-reload
systemctl enable usb-mount-cleanup.service
systemctl restart polkit

echo ""
echo "=== Installation abgeschlossen! ==="
echo ""
echo "USB-Sticks werden jetzt automatisch unter /media/pi/<LABEL> gemountet."
echo "Teste es mit: USB-Stick einstecken und 'lsblk' ausführen"
echo ""
