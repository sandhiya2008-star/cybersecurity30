#!/bin/bash
echo "Enter website name (Example: google.com)"
read site

# Check if website is Online or Offline
if ping -c 1 $site > /dev/null; then
    echo "$site is ONLINE"
    # Show response time
    ping -c 1 $site | grep "time="
else
    echo "$site is OFFLINE"
fi
