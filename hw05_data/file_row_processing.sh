#!/usr/bin/env bash
set -euo pipefail

input_text=mobydick.txt
rows_file=rows.txt
output_file=post_processing_file.txt

if [[ ! -f "$input_text" ]]; then
    echo "Input file not found: $input_text" >&2
    exit 1
fi
if [[ ! -f "$rows_file" ]]; then
    echo "Rows file not found: $rows_file" >&2
    exit 1
fi

processed_count=0
: > "$output_file"

while IFS= read -r line_number || [[ -n "$line_number" ]]; do
    line_number="${line_number%$'\r'}"
    if [[ -z "$line_number" ]]; then
        continue
    fi
    if ! [[ "$line_number" =~ ^[0-9]+$ ]]; then
        echo "Invalid line number: $line_number" >&2
        exit 1
    fi
    line_text="$(sed -n "${line_number}p" "$input_text")"
    printf 'Line %s: %s\n' "$line_number" "$line_text" | tee -a "$output_file"
    processed_count=$((processed_count + 1))
done < "$rows_file"

printf 'Processed lines: %s\n' "$processed_count" | tee -a "$output_file"
