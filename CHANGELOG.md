# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2025-12-16

### Added
- Initial release
- Automatic USB mounting using systemd-mount
- udev rules for hotplug support
- Boot cleanup service
- Polkit rules for headless operation
- Support for exfat, vfat, ext4, ntfs filesystems
- Automatic installation script
- Comprehensive README with examples

### Features
- Hotplug-capable (mount on insert, unmount on remove)
- Name-independent (uses label/UUID)
- Boot-safe (no fstab entries)
- Clean cleanup of mount points
- Files owned by pi user
- Production-ready for industrial PLC systems
