#!/bin/bash
# file-count.sh

echo "Counting files by type in the current directory..."

# Extract file extensions, count unique types
ls *.* 2>/dev/null | awk -F. '{print $NF}' | sort | uniq -c > file-types.txt

echo "Results saved to file-types.txt:"
cat file-types.txt
