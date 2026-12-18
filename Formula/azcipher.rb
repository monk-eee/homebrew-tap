class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  version "0.2.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.0/azcipher-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "51a41286cb3465ece323456ba530dc864a542e96a8c418336c9ea3b10d54a10e"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.0/azcipher-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5cf4e95444df9fb7dbbfe12c0948cfc04225f2d3c292bbb599af158431d3fc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.0/azcipher-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "372b57bb04793330dfa0b83ce289ccad63e6e340433a83ba98115a6d5c047328"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.0/azcipher-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "198744808d352694187de36cb1a4b2b524c5686518196c75a605ee994d241dc1"
    end
  end

  def install
    bin.install "azcipher"
  end

  test do
    assert_equal "azcipher #{version}", shell_output("#{bin}/azcipher --version").strip
    system bin/"azcipher", "doctor"
    system bin/"azcipher", "conformance", "export"
  end
end
