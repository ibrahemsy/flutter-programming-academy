#!/bin/bash
set -e
cd "$(dirname "$0")"
# Prefer sequential frag_*.b64 (full curriculum archive)
if ls frag_*.b64 >/dev/null 2>&1; then
  cat frag_*.b64 | base64 -d > courses.tar.gz
elif ls chunk_*.b64 >/dev/null 2>&1; then
  cat chunk_*.b64 | base64 -d > courses.tar.gz
elif ls c000_*.b64 >/dev/null 2>&1; then
  echo "Incomplete archive fragments; need all frag_*.b64 files."
  exit 1
else
  echo "No archive fragments found."
  exit 1
fi
tar -xzf courses.tar.gz -C ..
rm -f courses.tar.gz
echo "Restored 24 course JSON files (1200 lessons) into assets/courses/"
ls -1 ../*.json 2>/dev/null | wc -l
