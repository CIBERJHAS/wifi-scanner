#!/bin/bash
echo "=== JHAS - WIFI SCANNER v3 ==="
echo "[+] Escaneando 192.168.0.0/24..."
nmap -sn 192.168.0.0/24 -oG - | grep "Up"
echo "[+] Feito!"
