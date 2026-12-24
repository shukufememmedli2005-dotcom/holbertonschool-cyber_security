# Buffer Overflow & Process Memory

Introductory memory-manipulation exercise: reading and writing another
process's heap directly through `/proc/<pid>/mem`.

## `read_write_heap.py`
Given a PID, a search string and a replacement string, the script:
1. parses `/proc/<pid>/maps` to find the heap segment bounds,
2. reads the heap from `/proc/<pid>/mem`,
3. locates the search string and overwrites it in place (padded with null
   bytes so the replacement is the same length or shorter).

```
sudo ./read_write_heap.py <pid> <search_string> <replace_string>
```

## Skills practised
- Understanding process memory layout (heap, maps)
- Direct memory read/write via `/proc`
- Why writable, predictable memory is a security concern
