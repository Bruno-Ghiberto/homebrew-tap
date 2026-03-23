# GoReleaser Configuration Notes for Homebrew Tap

## Status: Environment Variable Name Mismatch (MUST FIX)

There is a mismatch between the release workflow and the GoReleaser config for the
Homebrew tap token. This will cause GoReleaser to fail when pushing the updated
formula to the `homebrew-tap` repository.

### The Problem

**`cli/.goreleaser.yml`** (line 100) expects:
```yaml
token: "{{ .Env.HOMEBREW_TAP_TOKEN }}"
```

**`.github/workflows/release-cli.yml`** (line 37) passes:
```yaml
HOMEBREW_TAP_GITHUB_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}
```

The workflow sets the env var as `HOMEBREW_TAP_GITHUB_TOKEN` but GoReleaser reads
`HOMEBREW_TAP_TOKEN`. These do not match.

### Fix Required (pick one)

**Option A** -- Change the workflow (recommended, simpler):
In `.github/workflows/release-cli.yml`, change line 37 from:
```yaml
HOMEBREW_TAP_GITHUB_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}
```
to:
```yaml
HOMEBREW_TAP_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}
```

**Option B** -- Change GoReleaser:
In `cli/.goreleaser.yml`, change line 100 from:
```yaml
token: "{{ .Env.HOMEBREW_TAP_TOKEN }}"
```
to:
```yaml
token: "{{ .Env.HOMEBREW_TAP_GITHUB_TOKEN }}"
```

### GoReleaser brews config verification

The rest of the GoReleaser `brews` section is correctly configured:

| Field | Value | Matches tap? |
|-------|-------|--------------|
| `repository.owner` | `Bruno-Ghiberto` | Yes |
| `repository.name` | `homebrew-tap` | Yes |
| `directory` | `Formula` | Yes |
| `name` | `embedinator` | Yes |
| `homepage` | `https://github.com/Bruno-Ghiberto/The-Embedinator` | Yes |
| `description` | `TUI installer and manager for The Embedinator RAG system` | Yes |
| `license` | `Apache-2.0` | Yes |
| `skip_upload` | `auto` | Correct (skips for pre-releases) |
| `install` | `bin.install "embedinator"` | Yes |
| `test` | `assert_match "embedinator", shell_output(...)` | Yes |

No other changes needed in `.goreleaser.yml` beyond the token env var fix.
