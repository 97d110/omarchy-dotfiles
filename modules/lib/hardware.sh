#!/usr/bin/env bash
# Shared hardware predicates for machine-specific modules.
#
# This repo targets a single ASUS ROG laptop, but modules that drive
# laptop-only hardware still gate on the hardware actually being present
# rather than assuming.
#
# Not sourced by install.sh: it lives in modules/lib/, and install.sh globs
# modules/*.sh, which does not recurse.

# True only on an ASUS *laptop*. asus-nb-wmi is the notebook WMI driver, so it
# binds on ROG/ASUS laptops but not on ASUS desktop boards. The DMI vendor
# check alone would wrongly match an ASUS motherboard.
is_asus_laptop() {
  [ -d /sys/devices/platform/asus-nb-wmi ]
}

# True when asusd is available to service firmware writes.
has_asusd() {
  command -v asusctl >/dev/null 2>&1 && systemctl is-active --quiet asusd
}
