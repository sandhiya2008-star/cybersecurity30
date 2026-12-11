#!/bin/bash
echo "--- User Manager ---"
echo "1. Create New User"
echo "2. Delete User"
echo "3. List All Users"
echo "Choose an option:"
read choice

if [ $choice -eq 1 ]; then
    echo "Enter new username:"
    read username
    sudo useradd $username
    echo "User $username created successfully!"
elif [ $choice -eq 2 ]; then
    echo "Enter username to delete:"
    read username
    sudo userdel $username
    echo "User $username deleted!"
elif [ $choice -eq 3 ]; then
    echo "All Users:"
    cut -d: -f1 /etc/passwd
else
    echo "Invalid option!"
fi
