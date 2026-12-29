# rngo Hombrew Taps

For installing the rngo cli via [Homebrew](https://brew.sh) on macOS and Linux.

For more information about taps, see: https://docs.brew.sh/Taps

## Install the rngo CLI

Run:

```bash
brew install rngodev/tap/cli
```

## Development

The formula updates itself: once an rngo release has all its binaries, rngo's release workflow runs `update_formula.sh` for that version, checks the formula installs, and pushes "Bump CLI to <version>" to `main`. If that fails, rerun rngo's `homebrew` workflow from its Actions tab.

To update the formula by hand, run the script with a version (or none for the latest release), then commit and push `Formula/cli.rb`:

```bash
./update_formula.sh 0.44.0
```
