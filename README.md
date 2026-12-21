# Homebrew Tap for Symbiote

Install [Symbiote](https://github.com/AnuragAmbuj/Symbiote) on **macOS** or **Linux** with Homebrew:

## macOS (App + `sym` & `symd` CLIs)

```sh
brew install --cask anuragambuj/tap/symbiote
```

Upgrade:

```sh
brew upgrade --cask symbiote
```

Uninstall:

```sh
brew uninstall --cask symbiote
```

> **Note:** Public macOS bundles are currently unsigned and not notarized, so macOS Gatekeeper may show a standard unidentified-developer warning on first launch.

## Linux (`sym-ui`, `symd`, & `sym`)

```sh
brew install anuragambuj/tap/symbiote
```

Upgrade:

```sh
brew upgrade symbiote
```

Uninstall:

```sh
brew uninstall symbiote
```

> **Note:** On Ubuntu/Debian, install the runtime libraries (`libfontconfig1`, `libfreetype6`, `libxkbcommon0`, `libxkbcommon-x11-0`, `libwayland-client0`, `libxcb*`, `libvulkan1`, `mesa-vulkan-drivers`) if running the desktop UI `sym-ui`.
