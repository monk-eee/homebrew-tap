class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.1/azguard-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "dd5cd95043171ff64961a1f542d8c1c62831ab1ac725d643ddd2041d2f30d4f6"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.1/azguard-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "dfecae6e63272c73cdfbbe4f08a9fcf70b117d1fe9da1b53da1adea04443c66c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.1/azguard-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d592340b148d1cf54e58c6f4b23e87e8ca8936cb4c8a0cd89589f3f1f61ebce9"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.1/azguard-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "651ec414bc8c67e4e3ce9f18d28e922370b9b0a74e9612c2f55317804e867a30"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
