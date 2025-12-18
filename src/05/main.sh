#!/bin/bash

START_TIME=$(date +%s.%N)

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <directory_path_ending_with_slash>"
  exit 1
fi

DIR="$1"

if [[ ! -d "$DIR" ]]; then
  echo "Error: '$DIR' is not a valid directory"
  exit 1
fi

if [[ "${DIR: -1}" != "/" ]]; then
  echo "Error: Path must end with '/'"
  exit 1
fi

# === Collecting Data ===

# Total number of folders (including nested)
TOTAL_DIRS=$(find "$DIR" -type d 2>/dev/null | wc -l)

# Top 5 largest folders
TOP5_DIRS=$(du -h --max-depth=1 "$DIR" 2>/dev/null | sort -hr | head -n 6 | tail -n +2)

# Total number of files
TOTAL_FILES=$(find "$DIR" -type f 2>/dev/null | wc -l)

# File counts by type
CONF_COUNT=$(find "$DIR" -type f -name "*.conf" 2>/dev/null | wc -l)
TEXT_COUNT=$(find "$DIR" -type f -exec file --mime-type {} + 2>/dev/null | grep -c "text/")
EXEC_COUNT=$(find "$DIR" -type f -executable 2>/dev/null | wc -l)
LOG_COUNT=$(find "$DIR" -type f -name "*.log" 2>/dev/null | wc -l)
ARCHIVE_COUNT=$(find "$DIR" -type f \( -name "*.zip" -o -name "*.tar" -o -name "*.gz" -o -name "*.rar" -o -name "*.7z" \) 2>/dev/null | wc -l)
SYMLINK_COUNT=$(find "$DIR" -type l 2>/dev/null | wc -l)

# Top 10 largest files with type
TOP10_FILES=$(find "$DIR" -type f -exec du -b {} + 2>/dev/null | sort -nr | head -n 10 | while read -r size path; do
  type=$(file -b --mime-type "$path" | awk -F'/' '{print $2}')
  echo "$path, $(numfmt --to=iec --suffix=B $size), $type"
done)

# Top 10 largest executables with MD5
TOP10_EXEC=$(find "$DIR" -type f -executable -exec du -b {} + 2>/dev/null | sort -nr | head -n 10 | while read -r size path; do
  hash=$(md5sum "$path" 2>/dev/null | awk '{print $1}')
  echo "$path, $(numfmt --to=iec --suffix=B $size), $hash"
done)

END_TIME=$(date +%s.%N)
EXEC_TIME=$(echo "$END_TIME - $START_TIME" | bc)

# === Output ===

echo "Total number of folders (including all nested ones) = $TOTAL_DIRS"
echo "TOP 5 folders of maximum size arranged in descending order (path and size):"

i=1
echo "$TOP5_DIRS" | while read -r size path; do
  echo "$i - $path, $size"
  ((i++))
done

echo "Total number of files = $TOTAL_FILES"
echo "Number of:"
echo "Configuration files (with the .conf extension) = $CONF_COUNT"
echo "Text files = $TEXT_COUNT"
echo "Executable files = $EXEC_COUNT"
echo "Log files (with the extension .log) = $LOG_COUNT"
echo "Archive files = $ARCHIVE_COUNT"
echo "Symbolic links = $SYMLINK_COUNT"

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
i=1
echo "$TOP10_FILES" | while read -r line; do
  echo "$i - $line"
  ((i++))
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
i=1
echo "$TOP10_EXEC" | while read -r line; do
  echo "$i - $line"
  ((i++))
done

printf "Script execution time (in seconds) = %.2f\n" "$EXEC_TIME"
