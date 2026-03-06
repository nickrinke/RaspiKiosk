#!/bin/bash

# Allow display
export DISPLAY=:0

# Disable screen blanking, screensaver, power management features
xset s noblank
xset s off
xset -dpms

# Hide cursor ater 5 seconds of inactivity
unclutter -idle 5 -root &

# Start Chromium browser in fullscreen, ignore error dialogs, kiosk mode, direct to webpage
/usr/bin/chromium --noerrdialogs --disable-infobars --kiosk https://google.com/ &

# Function to disable the Windows key by remapping it to F24
disable_windows_key() {
    xmodmap -e "keycode 133 = F24"
}

# Function to get the idle time in seconds
get_idle_time() {
    echo $(xprintidle)
}

# Function to simulate keyboard shortcut
refresh_webpage() {
    xdotool keydown ALT + Home; xdotool keyup ALT + Home
}

# Disable the Windows key before entering the loop
disable_windows_key

# Main script
while true; do
    idle_time=$(get_idle_time)

    # Check if the user has been idle for more than 300 seconds (5 minutes)
    if [ "$idle_time" -gt 300000 ]; then
        echo "User has been idle for $((idle_time / 1000)) seconds. Going home..."
        refresh_webpage
    fi

    # Sleep for 1 second before checking again
    sleep 1
done
