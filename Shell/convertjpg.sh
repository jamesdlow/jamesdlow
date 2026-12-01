#!/bin/bash

# Usage: ./convert_png_to_jpg.sh /path/to/folder
# If no argument is provided, current directory is used.

set -euo pipefail

TARGET_DIR="${1:-.}"

# Verify directory exists
if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: Directory '$TARGET_DIR' does not exist."
  exit 1
fi

# Recursively find all .png files (case-insensitive)
find "$TARGET_DIR" -type f \( -iname "*.png" \) | while IFS= read -r file; do
  # Remove extension and append .jpg
  output="${file%.*}.jpg"

  echo "Converting: $file -> $output"

  # Convert using sips at 85% quality
  sips -s format jpeg -s formatOptions 85 "$file" --out "$output" >/dev/null
done

echo "Conversion complete."