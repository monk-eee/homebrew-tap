class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.3/azguard-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "e9d37d8d71618f6bd56ff694b7749afd4a82b44be45a7cd0e73dad1c925adc05"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.3/azguard-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "a94cc38e1523c333c6abbb8335be7f3c45d3196be9300b96d9d5af59d162bb6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.3/azguard-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7af6819884ee70fcff030b25f36fc684b78d844c28430d413392b0d8ccdb0cd"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.3/azguard-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8bbaa415a95bafbf0c31b969a980f469328e57065312ce728ffb2e99247dd2e"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
