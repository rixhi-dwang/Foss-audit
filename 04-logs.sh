#!/bin/bash
# Author: Rishi  (24BAI10811)

# Suggested log path for Git: /var/log/git.log

echo "================================================================================"
COUNT=0
while read -r line; do
  if [[ $line == *$2* ]]; then
    ((COUNT++))
    echo "$line"
  fi
done < $1
echo "Total occurrences of $2: $COUNT"
tail -n 5 $1 | grep $2
echo "================================================================================"