#!/bin/bash
echo "How long should the password be? (Example: 12)"
read length

# Generate strong password with Letters + Numbers + Symbols
password=$(tr -dc 'A-Za-z0-9!@#$%^&*()' < /dev/urandom | head -c $length)

echo "Your Strong Password is: $password"
