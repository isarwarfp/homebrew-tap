# Imran Sarwar’s Homebrew tap

[LeanHop](https://github.com/isarwarfp/leanhop) helps you review the prompts, code changes and token counts you record for a coding task, then decide what to try on a similar task.

```sh
brew install isarwarfp/tap/leanhop
leanhop --version
leanhop report --demo -o demo.html
leanhop assist --demo
```

Open `demo.html` in your browser. The fictional example works offline without an AI account or database. The terminal preview shows the checks LeanHop would suggest for another task.

For a real project, [configure recording](https://github.com/isarwarfp/leanhop/blob/v0.2.0/docs/TRACKING.md) or [connect an agent](https://github.com/isarwarfp/leanhop/blob/v0.2.0/docs/CONNECT.md). Recording is opt-in. The Claude Code bridge does not supply usage, and other agents need a compatible event adapter.

## Upgrade to 0.2.0

Review the [breaking changes](https://github.com/isarwarfp/leanhop/blob/v0.2.0/CHANGELOG.md) and back up your data and keys before running `brew update` and `brew upgrade isarwarfp/tap/leanhop`. Replace old hook and MCP commands. The previous `demo`, `analyze` and `init` commands are gone.

Apple Silicon Macs use the release binary. Other platforms build from the tagged source with Rust. The formula and LeanHop are licensed under the [Apache License 2.0](LICENSE).
