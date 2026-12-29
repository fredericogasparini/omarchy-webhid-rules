#!/bin/sh
# Libera teclado Akko e mouse Scyrox para os drivers web (WebHID).
set -e
cd "$(dirname "$0")"
sudo install -m 0644 70-akko.rules 70-scyrox.rules /etc/udev/rules.d/
sudo udevadm control --reload
sudo udevadm trigger --subsystem-match=hidraw --action=change
