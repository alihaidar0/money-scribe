# Security Policy

## Scope

Money Scribe handles financial records and account data. A build configured
with a valid `API_BASE_URL` uses the Django backend for authentication,
sessions, financial records, reports and CSV transfers. With an empty address,
the app uses in-memory repositories with invented data. Connection failures
never switch a connected session to demo mode.

In scope:

- Exposure of the user's financial or personal data: through logs, crash
  output, exported files, platform backups, or another app on the device
- Weaknesses in what the device stores (settings, the session tokens in the
  platform's secure storage), app lock or data import (for example a crafted
  CSV file that corrupts data or causes unintended behaviour)
- Weaknesses in how the app signs in and keeps the session (token handling and
  renewal, the bot check at sign-in, the 6-digit email codes, the password and
  email change, account deletion, the push token)
- Weaknesses in how data is sent to or stored on the server
  (authentication, authorization, transport)
- Secrets or credentials committed to the repository history
- A GitHub Actions workflow that could allow unauthorized code execution or
  exfiltration of secrets (e.g. via script injection through untrusted
  input, or an unpinned/compromised third-party action)
- A Husky hook or `postCreateCommand` that executes untrusted code
- A dependency (pub, npm or GitHub Action) with a known critical CVE

## Supported Versions

Only the latest release (the newest tag on `main`) receives security fixes.

## Data handling

- Financial data lives on the server, not on the device; it is sent only over
  encrypted connections (a build refuses a plain-text server address, except
  a backend on the developer's own machine in a debug build). The
  device keeps non-financial preferences separately from session tokens,
  device identifiers and lock material in platform secure storage. The app
  sends no analytics or tracking data.
- CSV exports can contain financial and personal information. The app stages
  the file in its private cache for sharing and cleans it up on the next export
  or app start. Copies shared outside the app are outside that cleanup.
- A password is sent as typed and never stored, logged or kept after the call;
  asking for it again (a new code to change the email) is done with a dialog.
  The app applies no password rule of its own: the server owns the policy.
- The session renews only on the one error the server defines for it, one
  renewal at a time; any other refusal ends the session on the device and
  clears the tokens. Signing out, deleting the account or a session the server
  ended also deletes the push token of the device.
- The app lock keeps only a salted hash of the PIN (PBKDF2-HMAC-SHA256) in the platform's secure storage.
  A 4-digit PIN can always be guessed if the storage is read, so what protects it is the limit on tries:
  no pause for four wrong PINs, then 30 seconds, 1, 5, 15 and 15 minutes, and after ten in a row the PIN
  stops working, the person is signed out and only the account password opens the app again. The count
  is stored before a PIN is checked and survives a restart; a clock set back can shorten a pause but never
  past 15 minutes. The fingerprint is checked by the system and the app never sees it; it is a switch of its own that
  turns on only after a fingerprint matched, and the PIN stays the way in either way. The lock belongs to
  the account that made it and stays when that person signs out, so signing back in finds it as it was; it is
  forgotten when another account signs in on the same phone, when the person taps "Forgot PIN?", after ten
  wrong PINs, and when the account is deleted. Its limits: the Android fingerprint check
  accepts the biometrics the system classes as strong or weak, and it guards the screen of the app, not the
  session tokens, which the secure storage protects.
- Signing in with the fingerprint (a switch in the Settings, apart from the lock) uses a key pair made in the
  phone's secure hardware (the Android Keystore, or the iOS Secure Enclave). The private key never leaves the
  hardware, needs a strong fingerprint for every use (never the device PIN) and stops working when a fingerprint
  is added or removed. The server keeps only the public key and checks a signed, single-use challenge that lives
  two minutes; on Android it also checks the key's attestation, so a phone that cannot vouch for its key (an
  emulator, a rooted phone) cannot turn it on. Turning it on needs the account password. Next to the key the
  phone keeps only the account's name and a masked email, in the secure storage. The key stays when the person
  signs out, which is what it is for; it is deleted when the person turns the switch off, when another account
  signs in on the phone, when the server no longer knows it (the password or the email was changed, it
  was not used for 30 days, another phone removed it) and when the account is deleted. The app never stores the
  password for this.
- In the production Android build the window is secure (blank in the recent-apps list, no screenshots or
  screen recordings).
- Waits (after wrong passwords or codes) come from the server and are counted
  down; the app never retries a failed sign-in or a refused code by itself.
- The bot check at sign-in runs in a web view and shares technical information
  with Cloudflare; the push token is held by Firebase (see
  [`docs/backend-api.md`](docs/backend-api.md)).
- Amounts, account names and other personal data are never written to logs
  or crash reports.
- Secrets are passed at build time (`--dart-define`) or kept in a local,
  gitignored `.env`; none are stored in the source. Server credentials and
  admin keys are never part of the app.

## Supply chain

- Every GitHub Action is pinned to a full commit SHA, workflows run with
  least-privilege `permissions:` and `persist-credentials: false`, and
  `${{ }}` values reach scripts only through `env:`. Dependabot proposes
  updates weekly with a 7-day cooldown, and `actionlint` and `zizmor` check
  every workflow on each pull request.
- Every pull request scans the packages resolved in `pubspec.lock` against
  the OSV vulnerability database, and audits the npm dependencies.
- The npm dependencies (Husky, commitlint) are locked in `pnpm-lock.yaml`;
  the Dart packages are locked in `pubspec.lock`.
- The dev image and the Flutter version are pinned to an exact build, so the
  toolchain changes only through a reviewed pull request.
- Release signing keys live only in the `production` environment's secrets
  ([`docs/android-signing.md`](docs/android-signing.md)).

## Reporting a Vulnerability

**Please do not open a public issue for security vulnerabilities**, and never
include real financial data in a report.

Report privately via [GitHub Security Advisories](https://github.com/alihaidar0/money-scribe/security/advisories/new)
for this repository. Include:

- A description of the vulnerability and its potential impact
- Steps to reproduce (a minimal example is ideal)
- A suggested fix, if you have one

Expect an initial response within **5 business days**. Once confirmed, a fix
will be prioritized and a GitHub Security Advisory published when a patch is
available.

## Related

Vulnerabilities in the base Docker image itself (OS packages, SDKs, CLI
tools) belong to [`flutter-devcontainer`'s security policy](https://github.com/alihaidar0/flutter-devcontainer/blob/main/SECURITY.md).
