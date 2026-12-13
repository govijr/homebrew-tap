# Homebrew tap

Install [terminal-activity](https://github.com/govijr/terminal-activity), a macOS terminal activity monitor:

```sh
brew tap govijr/tap
brew install govijr/tap/terminal-activity
```

Run `terminal-activity --help` for available commands. The live dashboard requires a terminal supporting the kitty graphics protocol. The formula currently pins a published terminal-activity commit; update its URL, version and SHA-256 together when releasing a new version.

Install [mac-cli](https://github.com/govijr/mac-cli), a terminal interface for controlling your Mac:

```sh
brew install govijr/tap/mac-cli
```

Run `mac --help` to get started. The formula builds from source and requires Xcode or the Xcode Command Line Tools.
