# veridynn's Homebrew tap

## Tapstick

[Tapstick](https://github.com/veridynn/tapstick) swaps your cursor for a comic pointer that taps on every click. Needs macOS 15 or later.

**Formula (recommended):** Homebrew builds it on your Mac, so macOS shows no security prompt. Needs the Command Line Tools (`xcode-select --install`).

```bash
brew install --formula veridynn/tap/tapstick
```

**Cask:** a prebuilt app for Apple Silicon. It also shows up in Homebrew app browsers. It is not signed by Apple, so allow the first launch once in System Settings → Privacy & Security → Open Anyway. Homebrew asks you to trust the tap first:

```bash
brew trust veridynn/tap
brew install --cask veridynn/tap/tapstick
```
