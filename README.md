# molovo/tap

Homebrew casks for apps by [molovo](https://molovo.co).

```sh
brew trust molovo/tap
brew install --cask molovo/tap/glyf
```

Homebrew asks you to trust a tap before it loads casks from outside Homebrew's own repositories.

| Cask | App |
| --- | --- |
| `glyf` | [Glyf](https://glyf.molovo.co), a menu bar character picker for Unicode, emoji and Nerd Font icons |

Glyf updates itself, so `brew upgrade` only matters for fresh installs. To bump the cask after a
release, update `version` and `sha256` in `Casks/glyf.rb` (`shasum -a 256 Glyf.dmg`).
