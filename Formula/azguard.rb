class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.0/azguard-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "36b607f39a4e01d0c0377258a6d3cc8f91570600e561a631e95663b8ffe30716"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.0/azguard-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "18bf3d869a247a4f207b726f7eb42beaad33a13b7341f6513c999cc508a9e6e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.0/azguard-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f69ab8e8d4295fd15f441035bad65465bca2eaa96399cde6d1e4d05a91eeac7b"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.0/azguard-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f98673e99e6bf55668e2e04470c073d64d413218cc0685d3a018dc4cc74297dd"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
