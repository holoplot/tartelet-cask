# homebrew-tartelet-cask

A Homebrew tap providing a Cask for [holoplot/tartelet](https://github.com/holoplot/tartelet), holoplot's fork of [Tartelet](https://github.com/shapehq/tartelet) — a macOS app that manages ephemeral GitHub Actions runners in virtual machines via [Tart](https://github.com/cirruslabs/tart).

This tap tracks **holoplot's fork and its own releases**, not upstream `shapehq/tartelet`. (Homebrew's official `homebrew-cask` repo already ships a cask for the upstream project, but it points at shapehq's releases.)

## Install

```sh
brew tap holoplot/tartelet-cask
brew install --cask tartelet

# runtime dependency, not installed automatically:
brew install cirruslabs/cli/tart
```

## Keeping up to date

holoplot cuts frequent point releases. This tap stays current automatically:

- [Renovate](https://docs.renovatebot.com/) watches `holoplot/tartelet`'s GitHub releases and opens a PR bumping the `version` in `Casks/tartelet.rb` whenever a new one ships.
- A GitHub Actions workflow (`.github/workflows/renovate-checksum-fixup.yml`) runs on those PRs, downloads the new release asset, recomputes its `sha256`, and pushes a fixup commit so every PR lands with a verified checksum.
- `.github/workflows/ci.yml` runs `brew style`, `brew audit --cask`, and a real `brew install --cask` on `macos-latest` for every PR, to catch a bad bump before merge.
