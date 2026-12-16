# monk-eee Homebrew Tap

[![Formula CI](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml/badge.svg?branch=main&event=push)](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml)

Official Homebrew formulae for the [Azuniverse](https://github.com/monk-eee/azuniverse) local Azure emulator family and [Starling](https://github.com/monk-eee/starling).

## Install the Azuniverse emulator suite

```sh
brew tap monk-eee/tap
brew install azuniverse azuifer azcipher azbus
```

| Formula | Product | Latest |
| --- | --- | --- |
| `azuniverse` | [Azuniverse](https://github.com/monk-eee/azuniverse) shared local host (identity, CA, discovery, clock, UI) | `0.2.1` |
| `azuifer` | [Azuifer](https://github.com/monk-eee/azuifer) local Azure Storage emulator | `0.5.0` |
| `azcipher` | [Azcipher](https://github.com/monk-eee/azcipher) local Azure Key Vault emulator | `0.1.0` |
| `azbus` | [Azbus](https://github.com/monk-eee/azbus) local Azure Service Bus emulator | `0.1.0` |

Launch the full stack under one clock and identity:

```sh
azuniverse up --with azuifer,azcipher,azbus
```

## Install Starling

```sh
brew install monk-eee/tap/starling
starling --version
```
