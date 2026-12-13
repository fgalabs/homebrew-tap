# Homebrew tap for Mynarch

Mynarch is a desktop app for personal and business finances. Your financial data never leaves your Mac.
More at <https://mynarch.fgalabs.com/>.

```sh
brew install --cask fgalabs/tap/mynarch
```

Installing by the full name trusts only this cask (Homebrew 6 and later ask you to trust casks
from taps outside Homebrew). Get new versions with `brew upgrade --cask mynarch`. Mynarch never
checks for updates itself.

Needs an Apple silicon Mac with macOS 12 or later.

`brew uninstall --zap mynarch` removes the app's settings and caches. It never touches your
ledger folder (`~/Mynarch`, or the folder set in `mynarch.dataPath`).
