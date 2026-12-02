#!/bin/bash
set -e
cd "$(dirname "$0")"
cat part_*.b64 | base64 -d > courses.tar.gz
tar -xzf courses.tar.gz -C ..
echo "Restored course JSON files to assets/courses/"
