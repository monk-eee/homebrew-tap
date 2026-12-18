class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.0/azguard-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c17c1f4203acc7af11225fd0776562f3bb2073bfe4b7107a673ba82e5b2c8c9f"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.0/azguard-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c46296bf1a2f0c1bb8147629b1ca2e362e87ccef78f5d17229cedcda44129019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.0/azguard-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "254311001278ce36aa95b2ddc51733a1908c057342b4bcd1b215fcfa59d0cab3"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.0/azguard-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "950ec374ff5e1793f78a6a7c7c4c6c06258c4f1e480fdb71b689e5fe65ab7a17"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
