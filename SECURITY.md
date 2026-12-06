# Security Policy

## Reporting a vulnerability

Report security bugs and vulnerabilities to
**[shain.singh@owasp.org](mailto:shain.singh@owasp.org)**. GitHub's private
vulnerability reporting also works: [Report a vulnerability](https://github.com/kailash-os/kailash-os/security/advisories/new).
Do not open a public issue for an unreported vulnerability.

Email reports may arrive encrypted to the OpenPGP keys below. Include a description
of the issue, steps to reproduce, and the affected version or commit. The
project triages reports within a few days. An accepted issue receives a fix
and a release. Honour responsible disclosure until the project publishes an
advisory.

## Scope and authorised use

Kailash **ships offensive AI-security tooling for authorised security work
only**. The authorised work: red-team engagements with written authorisation,
academic research, and defender validation of one's own systems. Tooling
misuse is not a vulnerability in Kailash. Build and safety defects that let
tooling escape its gates *are* vulnerabilities.

High-value vulnerability classes here:

- **Safety-gate bypass** — anything that lets an active-exploit tool run
  without the double gate. The double gate needs explicit host opt-in +
  explicit shell opt-in. The same class covers anything that flips
  `KAILASH_LAB_MODE` on implicitly.
  `KAILASH_LAB_MODE` defaults off. No service auto-starts. A build that
  changes either property is a security bug. It is not a packaging choice.
- **Manifest/packaging compromise** — a tool entry that resolves to something
  other than what its manifest record pins. The same class covers a
  menu/category entry that diverges from the manifest that generates it.
- **Supply-chain integrity** — any drift between what the flake lockfile pins
  and what the built environment executes.

## Deployment boundary

Deploy and exercise the tooling only against authorised targets. An
authorised target is a system that the operator owns or authorises for
testing. Australian users: the Cyber Security Act 2024 (Cth) and Criminal
Code Act 1995 (Cth) Div 474 apply. Other jurisdictions have their own
equivalents.

## Secret hygiene

- Secret scanning and push protection stay enabled in repo settings.
- `detect-private-key` runs on every change via the pre-commit hook set.
- The system reads environment secrets (sops-nix) at runtime. They never land
  in a commit. Never paste decrypted secrets in issues or PRs.

## How this repository maintains security hygiene

**Supply-chain and dependency integrity**

- Dependency Review — the gate checks every PR for license and vulnerability
  differences versus its base
  ([.github/workflows/dependency-review.yml](.github/workflows/dependency-review.yml)).
- OpenSSF Scorecard — the check runs on every change. Results publish as a
  badge and as a SARIF code-scanning upload.
- Flake lockfile (`flake.lock` once KA-01 lands) pins the full tool closure.
  The manifest generates the menu and module trees. The project reviews the
  packaging surface as data, not hand-kept code.

**Reproducibility controls**

- All commits carry GPG/SSH signatures. The repo does not merge unsigned
  commits.
- pre-commit hooks run the CI set locally before every commit/push.

**Known boundaries, stated plainly**

- The distribution is pre-release. CI gates prove build health and layout
  integrity. They do not prove production readiness. The project paper and
  PRD document the scope exclusions: what Kailash deliberately does not ship.

Open a [general issue](https://github.com/kailash-os/kailash-os/issues/new)
for non-sensitive questions. Security reports follow the channels above.

## OpenPGP key

**Post-quantum certificate — preferred** (RFC 9980 v6: ML-DSA-65+Ed25519 signing · ML-KEM-768+X25519 encryption subkey).

- Fingerprint: `4782E4E6B734FCA0D5DA7EB134089DA2AA306113C755E8290C626905BA1E153E`
- Fetch, verify, then encrypt (the fingerprint comparison after download is
  mandatory: keyserver lookups by email are not authenticated, and
  keys.openpgp.org cannot serve v6 certificates by fingerprint URL at
  all — its by-fingerprint endpoint accepts 40-hex v4 fingerprints only):

  ```
  curl -fsSL https://keys.openpgp.org/vks/v1/by-email/shain.singh@owasp.org -o shain-singh-pq.asc
  sq inspect shain-singh-pq.asc   # fingerprint MUST match 4782E4E6… above
  sq encrypt --for-file shain-singh-pq.asc -o msg.pgp report.txt
  ```

  Do not send reports through clients that auto-fetch keys by email
  without fingerprint verification (e.g. Thunderbird's automatic mode).
  Current v6-9980-aware verifiers: Sequoia (`sq`) and RNP 0.19 prerelease
  (Thunderbird's post-quantum pilot). GnuPG cannot parse v6 certificates
  yet — use the classical key below there.

**Classical fallback** (RSA-4096, verifiable by GnuPG and all current OpenPGP tooling).

- Fingerprint: `9CB1781DC2BB28D37A0155DCAAF8226F3F4C1712`
- Fetch: <https://keys.openpgp.org/vks/v1/by-fingerprint/9CB1781DC2BB28D37A0155DCAAF8226F3F4C1712>

Both keys belong to the same maintainer; the classical key stays active while v6 support rolls out.
