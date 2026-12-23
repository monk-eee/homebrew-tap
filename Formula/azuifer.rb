class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.0/azuifer-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "2fa825cb9cb7d6b841094ee23cca7248d24fe79bc40b7cfa7bdde45b20d87585"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.0/azuifer-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "fcd3a2b873d69785701d70445d2b1bacf7d0a927ad30b94573333fe6534929c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.0/azuifer-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdc007aed00dc851664c26c54b7a39898871251892239401d8adf1214854b747"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.0/azuifer-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fcb4e0eb374e2ff09a1a85e6132f82c38d46f89bc68fcbf49156df5ed0e47fa"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
