# linux-c-lab
# Integration Project

## Overview
This project combines Linux commands, shell scripting, and C programming. 
The script (`project.sh`) compiles a C program, runs it, saves output to a log, 
and creates a backup archive.

## How to Run
1. Make sure gcc is installed.
2. Run: `./project.sh`
3. Output is saved in `project-log.txt`.
4. Backup is stored in `project-backup.tar.gz`.

## Challenges & Solutions
- Issue: Forgetting to `chmod +x` scripts → Solved by always setting permissions.
- Issue: Input handling in C → Solved by using `fgets()` and trimming newlines.
