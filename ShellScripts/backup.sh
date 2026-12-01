#!/bin/bash
[ -z "$1" ] && echo "Usage: ./backup.sh <folder>" && exit 1
[ ! -d "$1" ] && echo "Folder not found" && exit 1
mkdir -p ~/DeveloperPortfolio_Backups
F="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
tar -czf ~/DeveloperPortfolio_Backups/$F "$1"
echo "SUCCESS: $F ($(du -sh ~/DeveloperPortfolio_Backups/$F | cut -f1))"
