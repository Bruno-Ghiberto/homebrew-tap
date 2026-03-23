# Homebrew Tap Setup Guide

Step-by-step instructions to get `brew install embedinator` working.

## Prerequisites

- A GitHub account with access to the `Bruno-Ghiberto` organization/user
- The main repository `Bruno-Ghiberto/The-Embedinator` already exists

## Step 1: Create the Homebrew Tap Repository

1. Go to https://github.com/new
2. **Repository name**: `homebrew-tap` (must be this exact name for `brew tap` to work)
3. **Owner**: `Bruno-Ghiberto`
4. **Visibility**: Public (Homebrew taps must be public)
5. **Do NOT** initialize with README (we will push our own files)
6. Click **Create repository**

## Step 2: Push These Files to the Tap Repository

From the root of `The-Embedinator`, run:

```bash
cd cli/homebrew-tap

git init
git add .
git commit -m "feat: initial Homebrew tap for embedinator CLI"
git branch -M main
git remote add origin git@github.com:Bruno-Ghiberto/homebrew-tap.git
git push -u origin main
```

## Step 3: Create a Personal Access Token for GoReleaser

GoReleaser needs a token with write access to the `homebrew-tap` repo so it can
push updated formula files on each CLI release.

1. Go to https://github.com/settings/tokens?type=beta (Fine-grained tokens)
   - Alternatively, classic tokens work too: https://github.com/settings/tokens
2. Click **Generate new token**
3. **Token name**: `goreleaser-homebrew-tap`
4. **Expiration**: Choose based on your preference (90 days, 1 year, or no expiration)
5. **Repository access**: Select **Only select repositories** and choose `Bruno-Ghiberto/homebrew-tap`
6. **Permissions**:
   - **Contents**: Read and write (required to push formula updates)
   - **Workflows**: Read and write (if the tap repo has GitHub Actions)
7. Click **Generate token** and copy it immediately

### For classic tokens (alternative)

If you prefer classic tokens:
1. Go to https://github.com/settings/tokens
2. Click **Generate new token (classic)**
3. **Scopes**: Check `repo` (Full control of private repositories)
4. Generate and copy

## Step 4: Add the Token as a Secret in The-Embedinator

1. Go to https://github.com/Bruno-Ghiberto/The-Embedinator/settings/secrets/actions
2. Click **New repository secret**
3. **Name**: `HOMEBREW_TAP_TOKEN`
4. **Value**: Paste the token from Step 3
5. Click **Add secret**

This secret is referenced in `.goreleaser.yml` as `{{ .Env.HOMEBREW_TAP_TOKEN }}` and
in the GitHub Actions release workflow as `HOMEBREW_TAP_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}`.

## Step 5: Verify the Setup

### Before the first release

Test that the tap can be added (the formula will not install yet):

```bash
brew tap Bruno-Ghiberto/homebrew-tap
brew info embedinator
```

You should see the formula metadata (description, homepage) even though
the download URLs are placeholders.

### After the first CLI release

Once you push a `cli/v*` tag and GoReleaser runs:

```bash
brew update
brew install embedinator
embedinator version
```

The formula in the tap repo will be automatically updated by GoReleaser with
the correct download URLs and SHA256 checksums.

## How It Works

1. You push a tag like `cli/v0.1.0` to `The-Embedinator`
2. GitHub Actions triggers the GoReleaser release workflow
3. GoReleaser builds binaries, creates a GitHub Release, and computes checksums
4. GoReleaser pushes an updated `Formula/embedinator.rb` to `Bruno-Ghiberto/homebrew-tap`
5. Users run `brew update && brew upgrade embedinator` to get the new version

## Troubleshooting

### "Error: No available formula with the name embedinator"

The tap was not added. Run `brew tap Bruno-Ghiberto/homebrew-tap` first.

### GoReleaser fails to push to homebrew-tap

Check that:
- The `HOMEBREW_TAP_TOKEN` secret exists in The-Embedinator repo settings
- The token has `repo` scope (or fine-grained Contents: write) for the `homebrew-tap` repo
- The token has not expired

### Formula audit fails

The `audit.yml` workflow runs `brew audit --strict`. If it fails after GoReleaser
updates the formula, check the GoReleaser `brews` config in `cli/.goreleaser.yml`.
