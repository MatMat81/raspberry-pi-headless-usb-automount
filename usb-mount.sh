#!/bin/bash
ACTION=$1
DEVNAME=$2

if [ "$ACTION" == "add" ]; then
    # Warten bis Device bereit ist
    sleep 2
    
    # Label oder UUID holen für Mount-Punkt
    LABEL=$(blkid -o value -s LABEL /dev/$DEVNAME 2>/dev/null)
    UUID=$(blkid -o value -s UUID /dev/$DEVNAME 2>/dev/null)
    MOUNT_NAME="${LABEL:-$UUID}"
    
    if [ -n "$MOUNT_NAME" ]; then
        MOUNT_DIR="/media/pi/$MOUNT_NAME"
        mkdir -p "$MOUNT_DIR"
        chown pi:pi "$MOUNT_DIR"
        
        # Mit systemd-mount mounten
        systemd-mount --no-block --collect --owner=pi /dev/$DEVNAME "$MOUNT_DIR" 2>&1 | logger -t usb-mount
    fi
    
elif [ "$ACTION" == "remove" ]; then
    # Alle mounts von diesem Device unmounten
    systemd-umount /dev/$DEVNAME 2>&1 | logger -t usb-mount
    
    # Aufräumen: Leere Mount-Verzeichnisse in /media/pi löschen
    find /media/pi -maxdepth 1 -type d -empty -delete 2>/dev/null
    
    logger -t usb-mount "USB device $DEVNAME removed and cleaned up"
fi
