# Homebrew Tap for The Embedinator

Official [Homebrew](https://brew.sh/) tap for [The Embedinator](https://github.com/Bruno-Ghiberto/The-Embedinator) CLI.

## Installation

```bash
brew tap Bruno-Ghiberto/homebrew-tap
brew install embedinator
```

## Upgrading

```bash
brew update
brew upgrade embedinator
```

## Uninstalling

```bash
brew uninstall embedinator
brew untap Bruno-Ghiberto/homebrew-tap
```

## About

The `embedinator` CLI is a TUI installer and manager for The Embedinator RAG system.
It handles environment setup, Docker orchestration, GPU detection, and first-run configuration.

Formulae in this tap are **auto-updated by GoReleaser** on each release of the CLI.
You do not need to manually edit the formula files -- they are overwritten by the CI/CD pipeline
when a new `cli/v*` tag is pushed to the main repository.

## License

Apache-2.0
