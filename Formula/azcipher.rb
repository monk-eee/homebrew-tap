class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.1.0/azcipher-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0fc7c231de1eed2eaa647029af9b0824c41390e9015cd5750f0deea1a4946ed6"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.1.0/azcipher-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c47f12abe620d769804d8587443bb4c212d59666ee9ff1caacb9b3ddda5b38ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.1.0/azcipher-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f9733c1b5bc9e1f73d8bdadc7d4b4f05dbda997dfc29e17a6260de4933ba5f6"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.1.0/azcipher-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb89e1c1108fdcd0afc9907b871327b6d524f949cec59215d8b73ffb6fead51a"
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
