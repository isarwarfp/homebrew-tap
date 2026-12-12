# Imran Sarwar’s Homebrew tap

Install [LeanHop](https://github.com/isarwarfp/leanhop) and explore an offline dashboard with no account or database.

```sh
brew install isarwarfp/tap/leanhop
leanhop demo
```

For a saved single turn from Codex, run `leanhop analyze --agent codex --submitted --open run.jsonl`. Reports contain metadata and should be kept private. The [quick start](https://github.com/isarwarfp/leanhop/blob/main/docs/QUICKSTART.md) covers the other supported log formats.

To update, run `brew update` and `brew upgrade leanhop`. Back up existing LeanHop data and run `leanhop init` on your database after updating.

The formula and LeanHop are licensed under the [Apache License 2.0](LICENSE).
