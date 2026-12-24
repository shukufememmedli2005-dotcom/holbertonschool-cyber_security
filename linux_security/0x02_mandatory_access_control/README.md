# Mandatory Access Control (SELinux / AppArmor)

Working with mandatory access control on Linux: reading the current enforcement
mode and managing SELinux port, user and boolean policy with `semanage` and
`setsebool`.

## Skills practised
- Checking SELinux status (`sestatus`) and AppArmor profiles (`aa-status`)
- Listing and adding SELinux port mappings (e.g. `http_port_t` on TCP 81)
- Listing SELinux user mappings and adding login mappings
- Listing booleans and persistently enabling one (`httpd_can_sendmail`)
