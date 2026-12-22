# neosergio/tap

Homebrew formulae and casks.

```sh
brew install neosergio/tap/didwhat
brew install neosergio/tap/git-wrong-email
brew install --cask neosergio/tap/latam-keyboard
brew install --cask neosergio/tap/loregap
brew install --cask neosergio/tap/noonly
```

| Formula | |
|---|---|
| [didwhat](https://github.com/neosergio/didwhat) | Your commits across every git repo under a folder, grouped by day (published by didwhat's release workflow) |
| [git-wrong-email](https://github.com/neosergio/git-wrong-email) | Refuse commits and pushes made under the wrong email |

| Cask | |
|---|---|
| [latam-keyboard](https://github.com/neosergio/Latam-Keyboard) | Latin American keyboard layouts for macOS |
| [loregap](https://github.com/neosergio/loregap-releases) | Study trainer for the Claude Certified Developer certification (checksum printed by its release script) |
| [noonly](https://github.com/neosergio/noonly-releases) | Work memory stored in Markdown worklogs (checksum printed by its release script) |

## Releasing a new version of a formula

```sh
curl -sL https://github.com/neosergio/<repo>/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Update `url` (or `version`, for a cask) and `sha256` in `Formula/<name>.rb` or `Casks/<name>.rb`, then
`brew audit --strict --online neosergio/tap/<name>` and
`brew test neosergio/tap/<name>` before pushing.
