#!/bin/bash
TARGET_DIR="${1:-$HOME/Downloads}"
organised=0; skipped=0
for filepath in "$TARGET_DIR"/*; do
    [ -f "$filepath" ] || continue
    filename=$(basename "$filepath")
    ext="${filename##*.}"
    [ "$ext" = "$filename" ] && { ((skipped++)); continue; }
    mkdir -p "$TARGET_DIR/$ext"
    mv "$filepath" "$TARGET_DIR/$ext/"
    echo "Moved: $filename --> $ext/"
    ((organised++))
done
echo "Done! Organised: $organised | Skipped: $skipped"
