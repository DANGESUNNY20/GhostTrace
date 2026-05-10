#!/bin/bash

echo "=============================="
echo "   Simple Port Scanner"
echo "=============================="

read -p "Enter Target IP: " ip

ports=(21 22 23 25 53 80 443 8080)

for port in "${ports[@]}"
do
    timeout 1 bash -c "echo >/dev/tcp/$ip/$port" 2>/dev/null

    if [ $? -eq 0 ]
    then
        echo "[OPEN] Port $port is open"
    else
        echo "[CLOSED] Port $port is closed"
    fi
done
