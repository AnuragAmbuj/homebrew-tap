# Homebrew Tap

Homebrew formulae and cask for projects by [AnuragAmbuj](https://github.com/AnuragAmbuj):

- [KubeSpark](https://github.com/AnuragAmbuj/kubespark)
- [Symbiote](https://github.com/AnuragAmbuj/Symbiote)

## KubeSpark

Install [KubeSpark](https://github.com/AnuragAmbuj/kubespark) on **macOS** or **Linux** with Homebrew:

### macOS (`KubeSpark.app`)

```sh
brew install --cask anuragambuj/tap/kubespark
```

Upgrade:

```sh
brew upgrade --cask kubespark
```

Uninstall:

```sh
brew uninstall --cask kubespark
```

> **Note:** Public macOS bundles are ad-hoc signed and **not notarized by Apple**, so macOS Gatekeeper may block the first launch. Approve it once under **System Settings → Privacy & Security → Open Anyway**, or clear the quarantine flag from Terminal:

```sh
xattr -dr com.apple.quarantine /Applications/KubeSpark.app
open /Applications/KubeSpark.app
```

### Linux (`kubespark`)

```sh
brew install anuragambuj/tap/kubespark
```

Upgrade:

```sh
brew upgrade kubespark
```

Uninstall:

```sh
brew uninstall kubespark
```

> **Note:** On Ubuntu/Debian, install the runtime libraries (`libxcb1`, `libxkbcommon-x11-0`, `libvulkan1`, `libwayland-client0`, `libfontconfig1`, `libssl3`) if launching the desktop UI.

## Symbiote

Install [Symbiote](https://github.com/AnuragAmbuj/Symbiote) on **macOS** or **Linux** with Homebrew:

### macOS (App + `sym` & `symd` CLIs)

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

### Linux (`sym-ui`, `symd`, & `sym`)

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