#!/usr/bin/env bash

set -euo pipefail

DEVICE_NAME="Espressif Systems ESP32-S3 F1 Keyboard"

# sudo vor der eigentlichen Präsentation authentifizieren
sudo -v

# Passendes Input-Device automatisch finden
EVENT_DEVICE=$(
  grep -lFx "$DEVICE_NAME" /sys/class/input/event*/device/name 2>/dev/null \
    | sed -E 's#^/sys/class/input/(event[0-9]+)/device/name$#/dev/input/\1#' \
    | head -n1
)

clear

echo "ESP32-S3 HID Keyboard Test"
echo "──────────────────────────────"
echo

if [[ -z "${EVENT_DEVICE:-}" ]]; then
    echo "ESP32 keyboard not detected."
    echo
    echo "Connect the ESP32 and start again."
    exit 1
fi

echo "Device detected: ESP32-S3"
echo "USB HID keyboard: ready ✓"
echo
echo "Waiting for F1 events..."
echo

COUNT=0

sudo stdbuf -oL evtest --grab "$EVENT_DEVICE" 2>/dev/null |
while IFS= read -r line; do
    if [[ "$line" == *"KEY_F1"* && "$line" == *"value 1"* ]]; then
        COUNT=$((COUNT + 1))
        printf '[%s]  F1 received  ✓   #%02d\n' \
            "$(date '+%H:%M:%S')" "$COUNT"
    fi
done