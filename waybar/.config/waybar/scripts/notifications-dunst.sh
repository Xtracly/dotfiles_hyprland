#!/usr/bin/env bash
# ~/.config/waybar/scripts/notifications-dunst.sh

count=$(dunstctl count waiting 2>/dev/null || echo 0)
paused=$(dunstctl is-paused 2>/dev/null || echo "false")

if [ "$paused" = "true" ]; then
    icon=""           # DND
    class="dnd"
else
    if [ "$count" -eq 0 ]; then
        icon="󰂛"       # немає сповіщень
        class="none"
    else
        icon="󰂚"       # є сповіщення
        class="has"
    fi
fi

# Формуємо текст
if [ "$count" -gt 0 ]; then
    text="${count} ${icon}"
else
    text="${icon}"
fi

# Виводимо JSON (переконайтеся, що jq встановлено)
printf '{"text":"%s","class":"%s","tooltip":"Notifications: %d"}\n' \
    "$text" "$class" "$count"
