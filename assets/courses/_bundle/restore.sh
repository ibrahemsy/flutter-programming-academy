#!/bin/bash
set -e
cd "$(dirname "$0")"
n=$(ls frag_*.b64 2>/dev/null | wc -l)
echo "Found $n frag files"
if [ "$n" -lt 50 ]; then
  echo "Warning: too few fragments. Expected ~109 for full curriculum."
fi
# Sort to ensure correct order
cat $(ls frag_*.b64 | sort) | base64 -d > courses.tar.gz
tar -xzf courses.tar.gz -C ..
rm -f courses.tar.gz
echo "Restored JSON files:"
ls -1 ../*.json 2>/dev/null | wc -l
echo "Done. Courses should now be complete in assets/courses/"
