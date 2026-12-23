# Brain in a Vat Homebrew tap

The casks people install with `brew install --cask braininavatgroup/tap/<name>`. Today that is Writ alone, in `Casks/writ.rb`. The repository is public, and a merge to `main` is live at once: Homebrew reads the cask from here.

The check is `tools/check.sh`, the one CI runs. It styles, audits and downloads every cask in a throwaway copy of Homebrew under `.context/`: about 90 seconds the first time, 20 after that. `tools/pre-push` is the fast part of it: Claude Code runs it before it finishes and biv-ship before every push.

Never run `brew tap`, `brew trust`, `brew install` or `brew upgrade` on a Mac in use to test a cask; they change that Mac's own Homebrew and apps.

`version` and `sha256` change together, and only to a DMG already published on the app's GitHub releases page. `https://writ.braininavat.dance/appcast.json` names Writ's current version and checksum.

## Code Review Rules

For GitHub pull requests, read and apply [REVIEW.md](REVIEW.md) from the PR's base commit. If it is absent there, use the default review guidance.
