#!/bin/bash
echo "--- VPN Manager ---"
echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "Choose an option:"
read choice

if [ $choice -eq 1 ]; then
    echo "Connecting VPN..."
    sudo openvpn --config myvpn.ovpn &
elif [ $choice -eq 2 ]; then
    echo "Disconnecting VPN..."
    sudo pkill openvpn
    echo "VPN Disconnected!"
elif [ $choice -eq 3 ]; then
    echo "Your IP Address is:"
    curl ifconfig.me
    echo ""
else
    echo "Invalid option!"
fi
