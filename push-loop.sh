#!/bin/bash
for i in $(seq 1 10); do
  out=$(python3 ~/workspace/custom-connectors/custom.github-pat/bin/ghpat.py push ~/workspace/flop-scratch/runner-push 4orky flop-claim-page "claim runner page" 2>&1 | tail -2)
  echo "attempt $i $(date +%H:%M:%S): $out"
  if ! echo "$out" | grep -q "failed"; then echo "PUSH_OK"; exit 0; fi
  sleep 20
done
echo "PUSH_EXHAUSTED"; exit 1
