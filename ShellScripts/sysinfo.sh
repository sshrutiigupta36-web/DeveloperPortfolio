#!/bin/bash
echo "Shruti Gupta | 2601201028 | $(date)"
lscpu | head -15
free -h
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo "Report generated successfully."
