#!/bin/bash
mkdir -p reports
echo "=== Security scan started: $(date) ==="

echo "[1/4] Running Bandit (Python security scan)..."
bandit -r . -f txt -o reports/bandit-report.txt || true

echo "[2/4] Running pip-audit (dependency check)..."
pip-audit > reports/pip-audit.txt || true

echo "[3/4] Running ESLint (JavaScript code quality check)..."
# Auto-generate ESLint config if not found
if [ ! -f ".eslintrc.json" ]; then
    echo "ESLint config not found. Initializing..."
    npx eslint --init
fi

npx eslint . -f html -o reports/eslint-report.html || true

echo "[4/4] Running Network Scan (Nmap)..."
nmap -sS localhost -oN reports/nmap.txt || true

echo "=== Security Scan Completed Successfully ==="

