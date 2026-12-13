# OneMoreLint Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for [OneMoreLint](https://github.com/OneMoreLint) tools.

| Formula | What it lints | Install |
|---|---|---|
| [`korsai`](https://github.com/OneMoreLint/korsai) | Rust workspaces | `brew install onemorelint/tap/korsai` |
| [`kotachi`](https://github.com/OneMoreLint/kotachi) | Kotlin Gradle builds | `brew install onemorelint/tap/kotachi` |

Or tap first:

```bash
brew tap onemorelint/tap
brew install korsai kotachi
```

`kotachi` runs on the JDK from Homebrew's `openjdk` formula, which it installs as a dependency.
