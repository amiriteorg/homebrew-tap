# Amiriteorg Homebrew tap

Install the [Alchemi](https://alchemi.sh/) CLI on Apple silicon macOS or x86-64 Linux.

```sh
brew install amiriteorg/tap/alchemi
alchemi --version
```

From a Git checkout, run `alchemi review . --base HEAD` to review local changes.
The [guide](https://alchemi.sh/guide) covers scans, sandboxed tests and repair verification.
The formula installs the standalone CLI. Agent tooling and runner images install separately.

## Maintenance

Run `brew upgrade amiriteorg/tap/alchemi` to upgrade or
`brew uninstall amiriteorg/tap/alchemi` to remove it.

The formula downloads the [upstream release archives](https://github.com/amiriteorg/alchemi/releases)
and checks each SHA-256. Before updating the version and hashes, verify both
archives using the release's Sigstore instructions. Run `brew test amiriteorg/tap/alchemi`
on the installed version to check the CLI and a known finding.
