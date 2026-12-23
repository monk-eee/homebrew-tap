class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.0/azguard-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c4795e02e5615e7eac22a965674f448fb07a27a77b53cd36738df40898e75c5"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.0/azguard-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f5b4f3cce5f10c5fcbde34da4ffe37b8117b5d37f8ac8a5b6ca0fb34b59b2758"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.0/azguard-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "062d1a17c95dbca32446d0204d7cd33c9dd05f309ad07f67279a73a53aad97ae"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.0/azguard-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c8d51a36a7e6e6efe2b8c630cb8105b1684c5573d6ce08c070994e277c7034e"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
