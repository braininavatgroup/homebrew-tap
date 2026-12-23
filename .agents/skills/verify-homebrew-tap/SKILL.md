---
name: verify-homebrew-tap
description: Prove a cask in this tap works, without installing it. Use before opening a pull request, after a merge, or when asked whether a cask works.
---

# Verify the Homebrew tap

Run from the repository root, in order, and stop at the first failure.

| Step | Command | Proves |
|---|---|---|
| 1. Fast check | `tools/pre-push` | The silent-default lint, and that each cask is valid Ruby, in under a second. Claude Code runs it before it finishes, and biv-ship before a push |
| 2. The cask | `tools/check.sh` | Homebrew itself accepts each cask as it is in this checkout, downloads the real DMG, matches its checksum, opens it, and finds the app, its minimum macOS and its architectures as the cask says. Needs macOS and the network |
| 3. The version | `curl -fsSL https://writ.braininavat.dance/appcast.json` | Its `version`, `url` and `sha256` match `Casks/writ.rb`, so Homebrew offers the same Writ as the website |

Step 2 installs nothing. It runs in a throwaway copy of Homebrew at
`.context/homebrew`; delete that folder to start fresh. If the audit reports
GitHub's rate limit, it did not check the cask: wait for the time it names, or
let CI run it, which has a token. That is never a pass.

What no step proves: `brew install` putting the app in Applications, macOS
letting it open, and an upgrade from an older version. Those need a disposable
Mac, so record them as unverified. Never install a cask on a Mac in use to find
out.

Put the command, its result and the commit on the issue.
