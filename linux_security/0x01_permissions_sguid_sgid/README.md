# Permissions, SUID & SGID

Managing users, groups and file permissions, and hunting for the misconfigured
SUID/SGID binaries that are a classic local privilege-escalation vector.

## Skills practised
- Creating users/groups and setting ownership and mode bits
- Finding SUID (`-perm -4000`) and SGID (`-perm -2000`) files
- Spotting recently modified privileged binaries
- Understanding why a passwordless `sudoers` entry is dangerous

The scripts take a search path as `$1` and use `find ... -exec ls -l` to report
matching files.
