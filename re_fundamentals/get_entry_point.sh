#!/bin/bash

# 1. Argument validation
if [ -z "$1" ]; then
    echo "Error: Please provide a file name."
    exit 1
fi

file_name="$1"

# 2. Check that the file exists
if [ ! -f "$file_name" ]; then
    echo "Error: File '$file_name' does not exist."
    exit 1
fi

# 3. Check that the file is a valid ELF binary
if ! readelf -h "$file_name" > /dev/null 2>&1; then
    echo "Error: '$file_name' is not a valid ELF file."
    exit 1
fi

# 4. Extract header fields, trimming whitespace with xargs
magic_number=$(readelf -h "$file_name" | grep "Magic:" | sed 's/.*Magic://' | xargs)
class=$(readelf -h "$file_name" | grep "Class:" | sed 's/.*Class://' | xargs)
byte_order=$(readelf -h "$file_name" | grep "Data:" | sed 's/.*, //' | xargs)
entry_point_address=$(readelf -h "$file_name" | grep "Entry point address:" | sed 's/.*Entry point address://' | xargs)

# 5. Format and print the ELF header info
source ./messages.sh
display_elf_header_info
