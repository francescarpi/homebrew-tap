# Homebrew tap

Homebrew casks for my apps.

```bash
brew tap francescarpi/tap
brew trust francescarpi/tap
brew install --cask francescarpi/tap/awesomeb
brew install --cask francescarpi/tap/aftersight
```

| Cask | App |
| --- | --- |
| `awesomeb` | [AwesomeB](https://github.com/francescarpi/awesomeb), a Chromium-based browser with isolated profiles and workspaces |
| `aftersight` | [AfterSight](https://github.com/francescarpi/aftersight), the app and the `aftersight` command to review the changes in a git repository |

Both apps update themselves, so `brew upgrade` leaves them alone unless you pass `--greedy`.

## Updates

Publishing a release of either app runs its `Update Homebrew tap` workflow, which sends a `bump` event to this repository. That runs the `Bump casks` workflow: for each app it reads the latest published GitHub release, and when it is newer than the cask it downloads the asset, updates `version` and `sha256`, and pushes the change. It can also be run from the Actions tab, or locally with `scripts/bump.sh` (needs `gh`).

The app repositories need a `HOMEBREW_TAP_TOKEN` secret: a fine-grained token with access to this repository only and the `Contents: Read and write` permission.
