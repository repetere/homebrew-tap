# GPDoc CLI

Install the [GPDoc document tools and terminal editor](https://gpdoc.io/cli) using one of the methods below. This release pairs [GPDoc CLI 1.40.0](https://www.npmjs.com/package/@gpdoc/cli/v/1.40.0) with [FileKit 1.40.0](https://www.npmjs.com/package/@gpdoc/filekit/v/1.40.0).

## macOS and Linux

Use Homebrew for Apple Silicon, Linux x86-64 and Linux ARM64. On Intel Macs, run `brew install --formula repetere/tap/gpdoc-node` first. This installs the upstream Intel Node.js runtime in a separate keg for GPDoc and leaves the default Node on your PATH unchanged.

```sh
brew install repetere/tap/gpdoc
gpdoc version
brew test repetere/tap/gpdoc
```

To upgrade, run `brew update` followed by `brew upgrade --formula repetere/tap/gpdoc`. To uninstall, run `brew uninstall --formula repetere/tap/gpdoc`.

### Optional macOS cask

The cask provides the same command as the formula. Install only one. The Intel prerequisite above also applies to the cask.

```sh
brew install --cask repetere/tap/gpdoc
gpdoc version
```

Use `brew update` and `brew upgrade --cask repetere/tap/gpdoc` for updates. Remove it with `brew uninstall --cask repetere/tap/gpdoc`. If you installed the separate Intel runtime, you can remove it after uninstalling GPDoc with `brew uninstall repetere/tap/gpdoc-node`.

## Windows

In PowerShell with [Scoop](https://scoop.sh/) installed, add the Repetere bucket once. Scoop installs Node.js LTS from its main bucket.

```powershell
scoop bucket add repetere https://github.com/repetere/homebrew-tap
scoop install repetere/gpdoc
gpdoc version
```

Use `scoop update` and `scoop update gpdoc` for updates. Remove the command with `scoop uninstall gpdoc`.

## Try it

Run these commands in a directory where `sample.gpdoc.md` does not yet exist. Press Ctrl+Q to quit the editor.

```sh
gpdoc new sample.gpdoc.md --title "Sample"
gpdoc validate sample.gpdoc.md --json
gpdoc open sample.gpdoc.md
```

If a different version runs, check `command -v gpdoc` on macOS or Linux, or `Get-Command gpdoc` on Windows. An npm installation may come first on your PATH.

## Release and licensing

Each update follows publication of matching CLI and FileKit versions on npm and separate package-manager tests. The formula pins all 11 public npm archives by URL and SHA-256. The [release archives](https://github.com/repetere/homebrew-tap/releases/tag/gpdoc-cli-v1.40.0) contain the same package files, a `PUBLIC-ARTIFACTS.json` inventory with SHA-256 and npm integrity values, and a Windows launcher in the ZIP. No npm install scripts run during installation.

GPDoc CLI and FileKit 1.40.0 each include the MIT license. Dependencies retain their own licenses. The CLI includes notices for bundled dependencies under `lib/terminal` and `web`.
