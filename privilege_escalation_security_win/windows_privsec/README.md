# Windows Privilege Escalation

Escalating privileges on Windows by recovering credentials left behind by
automated deployment.

## `extract_password.py`
A Python tool that:
1. searches the standard unattend/sysprep answer-file locations,
2. extracts the `<AdministratorPassword>` field and decodes it (trying several
   encoding strategies rather than trusting the `PlainText` flag),
3. auto-detects the built-in Administrator account by its `-500` SID,
4. opens an elevated session with the recovered credentials and reads the flag.

No credentials are hardcoded — everything is recovered at runtime.

## Skills practised
- Enumerating unattended-install artefacts (unattend.xml, sysprep)
- Credential decoding (Base64 / UTF-16LE)
- PowerShell automation from Python

> Lab/VM use only.
