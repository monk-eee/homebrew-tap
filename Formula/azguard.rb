class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.1/azguard-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "c821f9d4bef81e8cd77e36849f9c5aafbbf6aabf85029add9e85e6a53e321e37"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.1/azguard-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "1f5e08e8826d68d8aa39aac2235960c65c0f263605afd3ad4632c969d4b254a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.1/azguard-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1aa3b3cbb12ba8aa631545d451bb52d96baf8b672292abe07f6e6f2119ccb612"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.1/azguard-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d0185b46294a98d290348c4be203fbae31b8ac8e5e0af00575fdb6a405419cc"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
