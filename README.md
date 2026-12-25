# Nanomader's Homebrew tap

## Read before install

Make your coding agent review a new skill before it installs it. [Read before install](https://github.com/nanomader/read-before-install)

```sh
brew install nanomader/tap/read-before-install
mkdir -p ~/.claude/skills
ln -s "$(brew --prefix)/opt/read-before-install/share/read-before-install" ~/.claude/skills/
```

For Codex, use `~/.agents/skills` instead of `~/.claude/skills`, and add [one line to your `AGENTS.md`](https://github.com/nanomader/read-before-install#install). Without it, Codex may install before you can answer.

## TokenQuilt

Show ChatGPT, Claude Code, Antigravity CLI and Grok Build activity on a GitHub profile. [TokenQuilt](https://github.com/nanomader/tokenquilt) combines approved ChatGPT accounts and updates daily on macOS. Version 3 requires a new setup.

```sh
brew install nanomader/tap/tokenquilt
tokenquilt status --json
tokenquilt preview -o preview.svg
```

If Homebrew requires trust, review [the formula](Formula/tokenquilt.rb) and use `brew trust --formula nanomader/tap/tokenquilt` to approve just TokenQuilt.

Run `tokenquilt setup YOUR_LOGIN` to check the destination. Add `--publish` to publish the SVG. On Linux, add `--manual` to use your own schedule.

## repo-huddle

Ask coding agents about your repositories in a shared web chat. [repo-huddle](https://github.com/nanomader/repo-huddle)

```sh
brew install nanomader/tap/repo-huddle
repo-huddle
```

Homebrew downloads a binary on Apple silicon with macOS 27. Elsewhere it builds from source.
Open <http://127.0.0.1:7878>. Sign in to an agent CLI or run `repo-huddle --mock-agent` and select Mock.
Keep the server on a trusted network. Anyone who can reach it can run agents as your user.

## Night Shift Coordinator

Run prepared Codex tasks in separate Git worktrees. Homebrew builds the CLI
from the tagged source on macOS and Linux. [Night Shift Coordinator](https://github.com/nanomader/night-shift-coordinator)

```sh
brew install nanomader/tap/night-shift-coordinator
nsc --version
```

## Search Stack

Install [Search Stack](https://github.com/nanomader/search-stack), a free desktop
app for comparing live search engines side by side:

```sh
brew install --cask nanomader/tap/search-stack
```

The Mac download supports **Apple silicon Macs running macOS 13 or newer**.
The current download is Developer ID signed and Apple-notarized (since 0.1.1). A normal
first-open confirmation for an internet download may still appear.

To update or remove it:

```sh
brew upgrade --cask nanomader/tap/search-stack
brew uninstall --cask nanomader/tap/search-stack
```

Uninstalling keeps your app settings and browser profiles.

## Maintenance

The Rust formulas use the source archive and SHA256 for each GitHub release.
For repo-huddle, run `brew install --build-bottle nanomader/tap/repo-huddle` after updating the formula and removing the previous bottle block.
Run `brew test nanomader/tap/repo-huddle` and `brew bottle --json` with the release download URL as `--root-url` and `nanomader/tap/repo-huddle` as the formula.
Upload the archive using the `filename` in the JSON file and copy the new bottle block into the formula.

Desktop installers are built and tested locally, then uploaded to GitHub Releases.
Update the cask's version and SHA-256 checksum after publishing a tested release.
GitHub Actions remains disabled for this repository; no hosted build service is needed.

The app's source, screenshots, and issue tracker are in
[nanomader/search-stack](https://github.com/nanomader/search-stack). MIT licensed.
