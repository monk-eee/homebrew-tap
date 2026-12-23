class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.4/azcipher-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "3c1aaa7d5328da1b4dd0b57d25b65dea4960626946bc1f56f050d55ef1fec007"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.4/azcipher-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "d6166b43b253bcb6e66ebec055a570a9f357a70476772beb65a05cc2849e006c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.4/azcipher-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b83b6d2b9b5f0d86aa2c99fab3d7af0b0dec46d2457bfad668050024ada6cbd"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.4/azcipher-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81f1265002f76ff8d4af72a811fa8e40448337f5cf16e0c898d871a22064bc09"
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
