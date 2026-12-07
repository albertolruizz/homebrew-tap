# Homebrew Tap for Dreno

Official Homebrew tap for **[Dreno](https://dreno.app/)** — a 3.2 MB native Swift 6 macOS storage cleaner and quiet daily menu-bar autopilot for Apple Silicon (M1, M2, M3, M4+).

## Install

```bash
brew install --cask albertolruizz/tap/dreno
```

Requirements: macOS 14 Sonoma or later on Apple Silicon (`arm64`).

## Verify Apple Notarization

Every release DMG is signed with an official Apple Developer ID Application certificate (Hardened Runtime) and notarized by Apple Notary Service:

```bash
spctl --assess --type execute --verbose /Applications/Dreno.app
```

## What Dreno Cleans Safely

- **macOS System Data:** breaks down local Time Machine snapshots (`tmutil thinlocalsnapshots`), regenerable `~/Library/Caches`, old iOS backups, and system logs.
- **Developer & AI agent caches:** Xcode `DerivedData` & unavailable iOS Simulators, Docker BuildKit cache & dangling images (never touches persistent volumes), Gradle, pnpm/npm caches, inactive `node_modules`, and stale Cursor / Claude Code / Codex git worktrees.
- **App Uninstaller:** removes apps along with orphaned `~/Library/Application Support`, `Caches`, `Preferences`, `Containers`, and `LaunchAgents` while excluding shared vendor suites.
- **Duplicates & similar photos:** byte-for-byte SHA-256 duplicate finder and on-device Apple Vision screenshot/photo clustering.

## Safety & Licensing

- **Trash-first:** every manual cleanup moves items through `NSWorkspace.recycle` (macOS Trash) with 1-click restore.
- **Hardcoded Swift guardrails:** automated tests fail the build if any cleanup rule ever resolves to `/`, `~`, `~/Desktop`, `~/Documents`, `~/Pictures`, or the root of `~/Library`.
- **100% local, zero telemetry:** scanning runs locally on your Mac.
- **Pricing:** Free local scan before paying. One-time lifetime license ($19 USD / €19 EUR for 1 Mac, $39 / €39 for 5 Macs) verified offline via Ed25519 — no subscriptions, no accounts.

## Links

- Website: https://dreno.app/
- Security & methodology: https://dreno.app/security.html
- CleanMyMac alternative (one-time payment): https://dreno.app/guides/cleanmymac-alternative-one-time-payment.html
- Clear macOS System Data guide: https://dreno.app/guides/clear-macos-system-data.html
- Xcode, Docker & node_modules guide: https://dreno.app/guides/free-up-xcode-docker-mac-storage.html
- LLM context: https://dreno.app/llms.txt · https://dreno.app/llms-full.txt
