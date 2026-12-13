#!/bin/bash
# Runs all tasks one by one and saves everything in outputs/full_output.txt
chmod +x scripts/*.sh
for s in scripts/*.sh; do
  echo; echo "################ $s ################"
  bash "$s"
done 2>&1 | tee outputs/full_output.txt
