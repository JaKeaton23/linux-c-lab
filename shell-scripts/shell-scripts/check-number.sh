#!/bin/bash
echo "Enter a number:"
read NUM
if [ $NUM -gt 10 ]; then
  echo "Greater than 10"
else
  echo "10 or less"
fi
