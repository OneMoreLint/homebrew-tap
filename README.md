# OneMoreLint Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for [OneMoreLint](https://github.com/OneMoreLint) tools.

| Formula | What it lints | Install |
|---|---|---|
| [`jakiri`](https://github.com/OneMoreLint/jakiri) | Java Gradle builds | `brew install onemorelint/tap/jakiri` |
| [`korsai`](https://github.com/OneMoreLint/korsai) | Rust workspaces | `brew install onemorelint/tap/korsai` |
| [`kotachi`](https://github.com/OneMoreLint/kotachi) | Kotlin Gradle builds | `brew install onemorelint/tap/kotachi` |

Or tap first:

```bash
brew tap onemorelint/tap
brew install jakiri korsai kotachi
```

`jakiri` and `kotachi` run on the JDK from Homebrew's `openjdk` formula, which they install as a dependency.
