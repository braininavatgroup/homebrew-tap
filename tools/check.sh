#!/usr/bin/env bash
# The one check, as CI runs it; needs macOS, Homebrew and the network. It
# styles, audits and downloads every cask as it is in this checkout, and never
# installs one. All of it runs in a throwaway copy of Homebrew under .context/,
# so this Mac's own taps, trusted casks and download cache are not touched.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

tools/pre-push

copy=$PWD/.context/homebrew
if [[ ! -x $copy/bin/brew ]]; then
  # The Homebrew installed here, at its own version, without its settings.
  git clone --quiet --depth 1 "file://$(brew --repository)" "$copy"
fi
mkdir -p "$copy/tmp" "$copy/config" "$copy/Library/Taps/braininavatgroup"
ln -sfn "$PWD" "$copy/Library/Taps/braininavatgroup/homebrew-tap"
export HOMEBREW_CACHE=$copy/cache HOMEBREW_LOGS=$copy/logs HOMEBREW_TEMP=$copy/tmp XDG_CONFIG_HOME=$copy/config
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1 HOMEBREW_NO_ENV_HINTS=1

for file in Casks/*.rb; do
  cask=braininavatgroup/tap/$(basename "$file" .rb)
  "$copy/bin/brew" trust --cask "$cask"
  "$copy/bin/brew" style --cask "$cask"
  "$copy/bin/brew" fetch --cask --force "$cask" # fails on a wrong checksum
  # Opens the download: its URL, minimum macOS, architectures and app name.
  "$copy/bin/brew" audit --cask --strict --online "$cask"
done
echo "homebrew-tap: ok"
