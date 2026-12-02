#!/bin/bash
set -e
cd "$(dirname "$0")"
n=$(ls frag_*.b64 2>/dev/null | wc -l)
echo "Found $n frag files (need ~65)"
cat frag_*.b64 | base64 -d > courses.tar.gz
tar -xzf courses.tar.gz -C ..
rm -f courses.tar.gz
echo "Restored:"
ls -1 ../*.json 2>/dev/null | wc -l
