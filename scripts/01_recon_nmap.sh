#!/usr/bin/env bash
# ==============================================================================
# 01_recon_nmap.sh - Reconhecimento inicial do alvo (Metasploitable 2)
# Uso: ./01_recon_nmap.sh <IP_ALVO>
# Exemplo: ./01_recon_nmap.sh 192.168.56.102
# ==============================================================================
set -euo pipefail

TARGET_IP="${1:-}"

if [[ -z "$TARGET_IP" ]]; then
  echo "Uso: $0 <IP_ALVO>"
  echo "Exemplo: $0 192.168.56.102"
  exit 1
fi

echo "[*] Iniciando reconhecimento de portas críticas (FTP, HTTP, SMB) em $TARGET_IP..."
nmap -sV -sC -p 21,80,139,445 "$TARGET_IP"

echo ""
echo "[+] Reconhecimento concluído. Verifique as versões de serviços acima antes de iniciar os testes."
