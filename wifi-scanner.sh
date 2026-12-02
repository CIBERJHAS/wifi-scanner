#!/bin/bash
echo "=== JHAS - WIFI SCANNER v6 ==="
echo "[+] Descobrindo sua rede..."
MEU_IP=$(python3 -c "import socket; s=socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.connect(('8.8.8.8', 80)); print(s.getsockname()[0]); s.close()")
echo "[+] Seu IP no Wi-Fi: $MEU_IP"
NET=$(echo $MEU_IP | cut -d. -f1-3)
echo "[+] Escaneando $NET.0/24..."
nmap -sn $NET.0/24 | grep -E "Nmap scan|Host is up|MAC Address"
echo "[+] Feito!"
