#!/usr/bin/env bash

power=$(bluetoothctl show | grep "Powered: yes")

device=$(bluetoothctl info | grep "Name" | cut -d ' ' -f2-)

if [[ "$power" == "" ]]; then
  echo "ᛒ Off"
elif [[ "$device" != "" ]]; then
  echo "ᛒ $device"
else
  echo "ᛒ On"
fi
