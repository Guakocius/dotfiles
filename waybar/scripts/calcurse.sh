#!/usr/bin/env bash

event=$(calcurse -Q 2>/dev/null | head -n1)

if [ -z "$event" ]; then
  echo "📅"
else
  echo "📅 $event"
fi
