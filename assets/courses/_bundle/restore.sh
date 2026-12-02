#!/bin/bash
set -e
cd "$(dirname "$0")"
if ls chunk_*.b64 1>/dev/null 2>&1; then
  cat chunk_*.b64 | base64 -d > courses.tar.gz
  tar -xzf courses.tar.gz -C ..
  rm -f courses.tar.gz
  echo "OK: restored from chunks"
elif ls part_*.b64 1>/dev/null 2>&1; then
  cat part_*.b64 | base64 -d > courses.tar.gz
  tar -xzf courses.tar.gz -C ..
  rm -f courses.tar.gz
  echo "OK: restored from parts"
else
  echo "ERROR: no chunk/part files. Copy JSON from local zip."
  exit 1
fi
