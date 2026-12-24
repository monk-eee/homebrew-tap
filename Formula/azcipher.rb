class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.5/azcipher-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "d8972ca968f98aba95401138a422d59ca5562141ea97c585933977429f0d2877"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.5/azcipher-0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "b654af04ab6820a5e657fa7229c9e444fc1e966bcb9933cfa5f9b1bc82b8a2be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.5/azcipher-0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f143811781d1bf853ba332a8d4c39d99ef4be2923490dc0cdfe038ef080f6d6c"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.5/azcipher-0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a82f5a65a5a8684c615ad16dc1f651c8e4843b0fcf205868bf5246160dfa08a"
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
