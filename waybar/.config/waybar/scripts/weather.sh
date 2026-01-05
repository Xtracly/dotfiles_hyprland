#!/usr/bin/env bash
# ~/.config/waybar/scripts/weather.sh

CITY="Kremenchuk"
UNITS="metric"
API_KEY="a8337cafaac999f68dbcbe11ff38e209"  # Отримати на openweathermap.org

weather=$(curl -sf "http://api.openweathermap.org/data/2.5/weather?q=$CITY&appid=$API_KEY&units=$UNITS")

if [ -n "$weather" ]; then
    temp=$(echo "$weather" | jq -r '.main.temp' | cut -d. -f1)
    desc=$(echo "$weather" | jq -r '.weather[0].description')
    icon=$(echo "$weather" | jq -r '.weather[0].main')
    
    case $icon in
        Clear) icon_display="☀️" ;;
        Clouds) icon_display="☁️" ;;
        Rain) icon_display="🌧️" ;;
        Snow) icon_display="❄️" ;;
        *) icon_display="🌤️" ;;
    esac
    
    echo "{\"text\":\"$icon_display $temp°C\",\"tooltip\":\"$desc\"}"
else
    echo "{\"text\":\"󰖐\",\"tooltip\":\"Немає зв'язку\"}"
fi
