#
# Minimal OrangeFox settings for Redmi 12 4G (fire)
# Add device-specific features only after the first recovery image is inspected.
#

OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_HIDE_NOTCH := 1
OF_CLOCK_POS := 1

# Keep backups capable of covering the actual recovery-bearing partition.
OF_QUICK_BACKUP_LIST := /boot;/vendor_boot;/data;
