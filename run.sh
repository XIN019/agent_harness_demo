#!/bin/bash

echo "================================"
echo "Agent Harness Demo: Run Checks"
echo "================================"

mkdir -p logs

echo "[1/1] Running pytest..."
pytest 2>&1 | tee logs/test.log

if [ ${PIPESTATUS[0]} -eq 0 ]; then
    echo "✅ All checks passed."
    exit 0
else
    echo "❌ Some checks failed. Please check logs/test.log"
    exit 1
fi