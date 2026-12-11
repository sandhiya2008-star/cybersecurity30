#!/bin/bash
echo "Searching for files bigger than 100MB in Home folder..."

# Find files bigger than 100MB
find ~ -type f -size +100M > /tmp/bigfiles.txt

cat /tmp/bigfiles.txt

echo ""
echo "Do you want to delete these files? (y/n)"
read answer

if [ "$answer" = "y" ]; then
    while read file; do
        rm "$file"
        echo "Deleted: $file"
    done < /tmp/bigfiles.txt
else
    echo "Okay, nothing deleted!"
fi
