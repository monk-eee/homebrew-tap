class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.0/azuniverse-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f878573a39280bc3523947b3b904cfba7b7d69d2158549fe3c19ae5e975bc43"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.0/azuniverse-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2c2404b3c7299db89a757035f2cb93eef50bfa338bedad14ca4f25120f48c1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.0/azuniverse-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d857ae4b9e8d2b7ae418ca3621ce27b1ead0b9c37715f3471b373df09eaf06d"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.0/azuniverse-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5f5139bbe0d338b4faa30a8185e1d7b18b3b3f5e16d1c1f95476c6104b65eba"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
