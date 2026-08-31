# homebrew-shguard

Homebrew tap for [shguard](https://github.com/tsukasaI/shguard), a `PreToolUse` hook that blocks dangerous shell commands for AI coding agents.

## Install

```bash
brew install tsukasaI/shguard/shguard
```

## Updating the formula

This formula installs a prebuilt binary from [shguard's GitHub Releases](https://github.com/tsukasaI/shguard/releases) (built by shguard's own `release.yaml` CI workflow) rather than building from source. On each new shguard release, `Formula/shguard.rb` needs its four platform URLs/`sha256` values and its `on_macos`/`on_linux` version-path segments bumped to the new tag. Checksums come from that release's own `SHA256SUMS` asset.
