#!/usr/bin/env bash

PLAYERCTL="playerctl"

status=$($PLAYERCTL --player=spotify status 2>/dev/null)

if [[ "$status" == "Playing" ]]; then
  icon="▶️"
elif [[ "$status" == "Paused" ]]; then
  icon="⏸️"
else
  exit 0
fi

artist=$($PLAYERCTL --player=spotify metadata artist 2>/dev/null)
title=$($PLAYERCTL --player=spotify metadata title 2>/dev/null)

echo "$icon $artist - $title"
