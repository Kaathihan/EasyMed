# Security Policy: EasyMed

## Reporting a vulnerability

Please **don't open a public issue** for security problems. Use GitHub's private reporting instead:
[**Report a vulnerability**](https://github.com/Kaathihan/EasyMed/security/advisories/new).
I'll acknowledge within 5 business days and keep you updated until it's fixed. Credit is given unless you prefer otherwise.

## Status

A 2022 university team project on Flutter 2.x / Dart 2.18. It isn't published to any app store and isn't actively maintained, but security reports are still welcome.

## Data handled

Medication names, schedules and reminders: **health data**. It's stored on the device in SQLite and, if a user signs in with Google, in the team's Firebase project.

## Controls

| Area | Control |
| --- | --- |
| Secrets | No API keys in the repo. Maps/Mapbox keys come from `--dart-define` and `local.properties`; `google-services.json` is git-ignored and history was purged of the old keys |
| Backups | `allowBackup="false"` plus data-extraction rules: medication data never leaves the device in cloud backups or device transfers |
| Network | Network security config forbids cleartext HTTP and user-installed CAs |
| Permissions | Least privilege: background location removed; location is only used while the pharmacy map is open |

## Known limitations

- **Local SQLite database is not encrypted.** Rooted devices or forensic tools could read it. `sqflite_sqlcipher` would fix this.
- **Release builds are signed with the debug key** (Flutter template default); a real release needs its own signing key, kept out of the repo.
- **Dependencies are from 2022** and won't resolve on Flutter 3. Dependabot alerts are on, but version-update PRs are off because they couldn't build on the pinned toolchain.
- The manifest hardening could not be build-tested here because it needs the Flutter 2.x toolchain.
- Restrict any Google Maps / Firebase keys you add to the app's package name and SHA-1 in Google Cloud Console.

## Automated checks on this repository

- Secret scanning with push protection, plus private vulnerability reporting
- Dependabot alerts, malware alerts and security update PRs
