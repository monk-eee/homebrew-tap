# monk-eee Homebrew Tap

[![Formula CI](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml/badge.svg?branch=main&event=push)](https://github.com/monk-eee/homebrew-tap/actions/workflows/test-formula.yml)

Official Homebrew formulae for the [Azuniverse](https://github.com/monk-eee/azuniverse) local Azure emulator family and [Starling](https://github.com/monk-eee/starling).

## Install the Azuniverse emulator suite

```sh
brew tap monk-eee/tap
brew install azuniverse azuifer azcipher azbus azguard azcrate azforge
```

| Formula | Product |
| --- | --- |
| [azuniverse](Formula/azuniverse.rb) | [Azuniverse](https://github.com/monk-eee/azuniverse) shared local host (identity, CA, discovery, clock, UI) |
| [azuifer](Formula/azuifer.rb) | [Azuifer](https://github.com/monk-eee/azuifer) local Azure Storage emulator |
| [azcipher](Formula/azcipher.rb) | [Azcipher](https://github.com/monk-eee/azcipher) local Azure Key Vault emulator |
| [azbus](Formula/azbus.rb) | [Azbus](https://github.com/monk-eee/azbus) local Azure Service Bus emulator |
| [azguard](Formula/azguard.rb) | [Azguard](https://github.com/monk-eee/azguard) local Microsoft Entra ID emulator |
| [azcrate](Formula/azcrate.rb) | [Azcrate](https://github.com/monk-eee/azcrate) local Azure Container Registry emulator |
| [azforge](Formula/azforge.rb) | [Azforge](https://github.com/monk-eee/azforge) local GitHub and Azure Repos emulator |

Start Azforge with the Azuniverse Workbench. Keep the sample repositories on loopback:

```sh
azuniverse up --with azforge --in-memory
```

## Install Starling

```sh
brew install monk-eee/tap/starling
starling --version
```
