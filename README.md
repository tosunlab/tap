# Hisar Homebrew tap

Homebrew formulae for [Hisar](https://tryhisar.com), the end-to-end encrypted password, SSH-key and secrets manager.

## Install the command-line tool

```sh
brew install tosunlab/hisar/hisar
```

This installs the standalone `hisar` and `hisar-ssh-sign` from the `cli-<version>` release on
[GitHub Releases](https://github.com/tosunlab/hisar/releases) for macOS and Linux (arm64 and x86_64). Sign in with `hisar login`.

On a Mac with the Hisar app, you do not need this: the app bundles `hisar` (Settings → Developer tools →
**Install command-line tool**) and `hisar` then works through the running app.

In a `Brewfile`:

```ruby
tap "tosunlab/hisar"
brew "hisar"
```

## Updates

`.github/workflows/autobump.yml` checks the newest `cli-<version>` release every day and opens a pull request that bumps
the formula's version and checksums.
