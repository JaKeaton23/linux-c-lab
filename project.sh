#!/bin/bash
set -euo pipefail

SRC_DIR="c-programs"
BIN_DIR="bin"
SHELL_DIR="shell-scripts"
LOG_DIR="logs"
LOG_FILE="$LOG_DIR/project-log.txt"
BACKUP="project-backup.tar.gz"
C_FILE="$SRC_DIR/contacts.c"
OUT="$BIN_DIR/contacts"

mkdir -p "$BIN_DIR" "$LOG_DIR"

{
  echo "========================================="
  echo "Integration Project Run: $(date)"
  echo "========================================="
} > "$LOG_FILE"

echo "[1/4] Compiling $C_FILE -> $OUT"
gcc -Wall -Wextra -pedantic -std=c11 "$C_FILE" -o "$OUT"
echo "Compile OK" | tee -a "$LOG_FILE"

echo "[2/4] Running contacts (list)"
printf "2\n" | "$OUT" | tee -a "$LOG_FILE"

echo "[3/4] Running contacts (add a contact)"
printf "1\nJohn Doe\n555-1234\n" | "$OUT" | tee -a "$LOG_FILE"

echo "[3.5/4] Running contacts (list again)"
printf "2\n" | "$OUT" | tee -a "$LOG_FILE"

if [ -f "contacts.txt" ]; then
  echo "--- contacts.txt contents ---" | tee -a "$LOG_FILE"
  cat contacts.txt | tee -a "$LOG_FILE"
  echo "-----------------------------" | tee -a "$LOG_FILE"
fi

echo "[4/4] Creating backup: $BACKUP"
tar -czf "$BACKUP" "$SRC_DIR" "$SHELL_DIR" "$LOG_DIR" "README.md" "project.sh"
echo "Backup created: $BACKUP" | tee -a "$LOG_FILE"

echo "=== Integration Project Finished Successfully ===" | tee -a "$LOG_FILE"
