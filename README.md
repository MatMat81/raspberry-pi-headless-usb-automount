# USB Auto-Mount für Raspberry Pi Bookworm (headless)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automatisches Mounting von USB-Sticks für headless Raspberry Pi 4 mit Bookworm 64-bit.

Entwickelt für industrielle PLC-Systeme mit CODESYS Runtime und Cockpit Backup-Plugin.

## Features

✅ Hotplug-fähig (Mount beim Einstecken, Unmount beim Rausziehen)
✅ Name-unabhängig (verwendet Label/UUID)
✅ Boot-sicher (keine fstab-Einträge)
✅ Sauberes Cleanup
✅ Dateien gehören dem pi-User
✅ Unterstützt: exfat, vfat, ext4, ntfs

## Installation

```bash
# Paket entpacken
unzip usb-automount.zip
cd usb-automount-package

# Installieren
sudo bash install.sh
```

## Nach der Installation

USB-Sticks werden automatisch gemountet unter:
```
/media/pi/<LABEL-oder-UUID>
```

## Testen

```bash
# USB-Stick einstecken
lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINT,LABEL,UUID

# Sollte unter /media/pi/ erscheinen
ls -la /media/pi/

# Logs prüfen
journalctl -t usb-mount -n 20
```

## Enthaltene Dateien

1. **99-usb-automount.rules** - udev-Regel für USB-Erkennung
2. **usb-mount.sh** - Mount-Script (systemd-mount)
3. **usb-mount-cleanup.service** - Cleanup-Service für Boot
4. **10-udisks2.pkla** - Polkit-Regel für headless-Betrieb
5. **install.sh** - Automatisches Installations-Script

## Deinstallation

```bash
sudo rm /etc/udev/rules.d/99-usb-automount.rules
sudo rm /usr/local/bin/usb-mount.sh
sudo systemctl disable usb-mount-cleanup.service
sudo rm /etc/systemd/system/usb-mount-cleanup.service
sudo rm /etc/polkit-1/localauthority/50-local.d/10-udisks2.pkla
sudo systemctl daemon-reload
sudo udevadm control --reload-rules
```

## Erstellt für

Mat's PLC Industrial Automation Systems
Raspberry Pi 4 mit CODESYS Runtime & Cockpit Backup Plugin

Dezember 2025

## Technische Details

Das System basiert auf:
- **systemd-mount** für robustes Mounting ohne D-Bus Session
- **udev-Regeln** für Hardware-Erkennung
- **systemd-Service** für Boot-Cleanup
- **Polkit-Regeln** für headless-Betrieb

Mount-Punkt: `/media/pi/<LABEL-oder-UUID>`

## Warum diese Lösung?

Viele Auto-Mount-Lösungen für Raspberry Pi sind für Desktop-Umgebungen konzipiert und funktionieren nicht zuverlässig im headless-Betrieb. Diese Lösung:

- Beeinflusst den Boot-Prozess nicht (keine fstab-Einträge)
- Funktioniert ohne Desktop-Session
- Räumt sauber auf beim Entfernen
- Ist ideal für industrielle/embedded Anwendungen

## Contributing

Beiträge sind willkommen! Bitte erstelle einen Pull Request oder öffne ein Issue.

## License

MIT License - siehe [LICENSE](LICENSE) Datei

## Support

Bei Problemen bitte ein GitHub Issue erstellen.
