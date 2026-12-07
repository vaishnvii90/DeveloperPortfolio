#!/usr/bin/env bash
# Author: VAISHNAVI PANDEY
set -e

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

source_folder=$1

if [ ! -d "$source_folder" ]; then
  echo "Error: folder does not exist: $source_folder"
  exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_${timestamp}.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"
size=$(du -h "$archive" | awk '{print $1}')

echo "Backup created: $archive (size: $size)"
echo "$timestamp SUCCESS $source_folder $archive" >> "$backup_dir/backup.log"
