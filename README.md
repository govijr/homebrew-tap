# Homebrew tap

Install [sysmon](https://github.com/govijr/TUITron/tree/main/examples/sysmon), a macOS terminal system monitor and app benchmarking tool:

```sh
brew tap govijr/tap
brew install sysmon
```

Run `sysmon --help` or `sysmon bench --help` for available commands. The live dashboard requires a terminal supporting the kitty graphics protocol. The formula currently pins a published TUITron commit; update its URL, version and SHA-256 together when releasing a new version.
