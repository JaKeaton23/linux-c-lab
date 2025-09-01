#!/bin/bash
# file-check.sh

echo "Enter a filename: "
read FILENAME

if [ -f "$FILENAME" ]; then
  echo "File '$FILENAME' exists."
  ls -l "$FILENAME"
else
  echo "File '$FILENAME' does not exist."
fi

