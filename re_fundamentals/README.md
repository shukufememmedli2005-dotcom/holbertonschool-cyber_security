# Reverse Engineering Fundamentals

Getting started with static analysis of ELF binaries: reading the header,
sections and entry point.

## `get_entry_point.sh`
Validates its argument is an ELF file, then uses `readelf -h` to extract the
magic number, class, byte order and entry point address, cleaning whitespace
with `xargs` before formatting the output.

## Skills practised
- ELF structure (header, sections, entry point)
- Static inspection with `readelf`
- Identifying external libraries a binary depends on
