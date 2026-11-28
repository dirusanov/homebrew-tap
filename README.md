# Vaulto Homebrew tap

Free, open-source Mac apps from Vaulto — one command to install, `brew upgrade` to update.

```bash
brew install --cask dirusanov/tap/vaulto-island   # Dynamic Island for the MacBook notch
brew install --cask dirusanov/tap/vaulto-note     # offline Whisper dictation
```

| App | What it does |
|---|---|
| [**Vaulto Island**](https://github.com/dirusanov/vaulto-island) | Your MacBook notch as a Dynamic Island: next-meeting countdown, one-click join, music, system stats — and your Vaulto Note dictation. Apple Silicon and Intel, macOS 14+. |
| [**Vaulto Note**](https://github.com/dirusanov/vaulto-note-mac) | Hold a key, speak, release — your words appear in any app. Whisper runs 100% on your Mac. Apple Silicon, macOS 14+. |

Both apps are signed with Developer ID and notarized by Apple.

## Update and remove

```bash
brew upgrade --cask vaulto-island vaulto-note          # Vaulto Note also updates itself
brew uninstall --cask vaulto-island                    # remove the app
brew uninstall --zap --cask vaulto-note                # …and its settings, history and models
```

## For maintainers

Casks follow the latest GitHub release of each app automatically: a workflow runs
`scripts/bump.sh` every 6 hours. Right after publishing a release you can run it
yourself (`COMMIT=1 scripts/bump.sh`) or start the *Update casks* workflow.

### Who uses the apps?

The apps have no analytics. `scripts/usage.sh` adds up what GitHub already knows:
archive downloads (Homebrew installs included), `appcast.xml` fetches — each installed
app with automatic updates checks about once a day, so their daily growth approximates
active installs — plus stars, page views and clones. `--save file.jsonl` appends a dated
snapshot so you can compare days.
