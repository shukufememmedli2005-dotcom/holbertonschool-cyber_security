# Windows Privilege Escalation via Unattended-Install Files

**Module:** `privilege_escalation_security_win/windows_privsec`
**Environment:** Holberton Windows privesc lab (LAB01 VM)

## The idea
When Windows is deployed at scale, admins use *answer files*
(`unattend.xml`, `sysprep.xml`) so setup runs without prompts. Those files
often contain the local Administrator password — sometimes in clear text,
sometimes as a weak Base64 "encoding" that isn't encryption at all. If one is
left on disk, any low-privileged user who can read it can recover admin
credentials and elevate.

I wanted to automate the whole chain instead of doing it by hand each time, so
I wrote [`extract_password.py`](../privilege_escalation_security_win/windows_privsec/extract_password.py).

## What the tool does
1. **Locate** — checks the standard answer-file paths (`C:\unattend.xml`,
   `C:\Windows\Panther\...`, the Sysprep folders, etc.).
2. **Extract** — pulls the `<AdministratorPassword>` block out with a regex and
   reads both `<Value>` and the `<PlainText>` flag.
3. **Decode** — this was the part that tripped me up. The lab's `<PlainText>`
   flag was misleading, so trusting it gave the wrong password every time. In
   v2 I stopped trusting the flag and try three strategies and keep the
   printable results:
   - treat the value as clear text (if PlainText really is true),
   - Microsoft's real rule: `Base64(UTF16LE(password + "AdministratorPassword"))`,
   - a plain single-pass `Base64(ASCII)` — which is what the lab actually used.
4. **Find the right account** — instead of assuming the user is literally
   "Administrator", it runs `Get-LocalUser` and picks the account whose SID ends
   in `-500` (the built-in admin, even if renamed).
5. **Elevate & read the flag** — builds a `PSCredential`, launches a hidden
   elevated PowerShell with `Start-Process -Credential`, and reads any
   `*flag*` file from every `C:\Users\*\Desktop`.

No password is hardcoded anywhere — everything is recovered at runtime.

## What I learned
- The biggest lesson was *don't trust metadata you don't control*. The
  `PlainText` flag lied, and the robust fix was to try multiple decodings and
  score them, not to special-case the lab.
- Matching the account by `-500` SID instead of the name "Administrator" is the
  kind of detail that makes a tool survive a renamed account.

## How a defender stops this
- Never leave answer files on disk after deployment; scrub `C:\Windows\Panther`
  and the Sysprep folders.
- Don't store plaintext/decodable admin passwords in automation — use LAPS so
  each machine has a unique, rotated local admin password.
- Alert on reads of `unattend.xml` / `sysprep.xml` by non-SYSTEM users.

> Lab/VM only. The recovered flag value is redacted here.
