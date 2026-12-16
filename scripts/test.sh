#!/usr/bin/env bash
# Taps this checkout (its committed HEAD), audits it, then installs, tests and removes every formula and cask.
set -euo pipefail
cd "$(dirname "$0")/.."
brew tap areguig/tap "$PWD"
brew trust --tap areguig/tap
brew audit --strict --online --tap areguig/tap
for f in Formula/*.rb; do
  n=areguig/tap/$(basename "$f" .rb)
  brew install --formula "$n" && brew test "$n" && brew uninstall --formula "$n"
done
for c in Casks/*.rb; do
  n=areguig/tap/$(basename "$c" .rb)
  brew install --cask "$n" && brew uninstall --cask "$n"
done
