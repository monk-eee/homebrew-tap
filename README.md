# monk-eee Homebrew Tap

[![Formula CI](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml/badge.svg?branch=main&event=push)](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml)

Official Homebrew formulae for the [Azuniverse](https://github.com/monk-eee/azuniverse) local Azure emulator family and [Starling](https://github.com/monk-eee/starling).

## Install the Azuniverse emulator suite

```sh
brew tap monk-eee/tap
brew install azuniverse azuifer azcipher azbus azguard azcrate azforge
```

| Formula | Product |
| --- | --- |
| [azuniverse](Formula/azuniverse.rb) | [Azuniverse](https://github.com/monk-eee/azuniverse) shared local host (identity, CA, discovery, clock, UI) |
| [azuifer](Formula/azuifer.rb) | [Azuifer](https://github.com/monk-eee/azuifer) local Azure Storage emulator |
| [azcipher](Formula/azcipher.rb) | [Azcipher](https://github.com/monk-eee/azcipher) local Azure Key Vault emulator |
| [azbus](Formula/azbus.rb) | [Azbus](https://github.com/monk-eee/azbus) local Azure Service Bus emulator |
| [azguard](Formula/azguard.rb) | [Azguard](https://github.com/monk-eee/azguard) local Microsoft Entra ID emulator |
| [azcrate](Formula/azcrate.rb) | [Azcrate](https://github.com/monk-eee/azcrate) local Azure Container Registry emulator |
| [azforge](Formula/azforge.rb) | [Azforge](https://github.com/monk-eee/azforge) local GitHub and Azure Repos emulator |

Start Azforge with the Azuniverse Workbench. Keep the sample repositories on loopback:

```sh
azuniverse up --with azforge --in-memory
```

## Install Starling

```sh
brew install monk-eee/tap/starling
starling --version
```

## Updating the seven Azuniverse formulae

[Check stable releases](.github/workflows/sync.yml) checks every four hours.
To check immediately, use **Actions → Check stable releases → Run workflow**
on `main`. The workflow uses this tap's `GITHUB_TOKEN`, not a product token.
It opens a PR for review, never merges or pushes to `main`.

For each newer stable `vX.Y.Z`, the tag must point to a commit on the
product's `main` or one of its `release/*` branches. Keep a release branch
until the tap has verified its tag if the commit is not on `main`.
The tag push's `release.yml` run must have succeeded at
that commit, including any Apple Silicon release gates. The updater verifies
`SHA256SUMS` against GitHub's asset digest and hashes the four macOS and
Linux archives against both sources. It changes only archive URLs and
checksums in the local formula. It never runs downloaded Ruby or binaries
in the write-enabled job. Azforge need not publish a `.rb` file.

### Repository owner setup

1. Under **Settings → Actions → General → Workflow permissions**, enable
   **Allow GitHub Actions to create and approve pull requests**. Keep default
   permissions read-only. The updater only creates PRs. It explicitly dispatches
   **Test Formula** on the PR branch because token-created PRs cannot be
   relied on to start CI automatically.
2. Under **Settings → Rules → Rulesets**, create an **Active** branch ruleset
   targeting `main`, with no bypass actors. Require a pull request, block
   force pushes and deletions, and require status checks from GitHub Actions:
   `test (macos-latest)`, `test (ubuntu-24.04)` and `updater`. Require the
   branch to be up to date before merging. Select the checks after their
   first runs. Without this rule, GitHub will not enforce the test gate.
3. Keep Issues enabled. [Failure reporting](.github/workflows/sync-alert.yml)
   opens or updates **Homebrew release sync needs attention** for an unsuccessful
   sync or dispatched test, including cancellations and timeouts. Watch the
   repository for issue updates.

An in-progress release waits for the next sync. A failed verification skips
that product and raises an alert, but verified updates for other products
can still reach review. Investigate digest discrepancies
with the product maintainer before retrying. For an existing PR with missing
checks, dispatch **Test Formula** on its `sync/releases-…` branch; a repeat
sync skips an identical open proposal. Close obsolete proposals and merge
only the up-to-date PR with passing checks. Close the alert after recovery.
