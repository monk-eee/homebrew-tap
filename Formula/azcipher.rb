class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.3/azcipher-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "8b230f9d30b6fffdb22f08846c9b454fcfa2bcfab6a47cd37d4bb54c6854f0f7"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.3/azcipher-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "87da8f7a040173b9f6596343ee14c784b4d4938b8d827003362afb8aa112946a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.3/azcipher-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4902eb6f232e59ea0657f98c4a6a0f30504db2d72fe5c608444084bcb73e18c"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.3/azcipher-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f067440929ca62deee3c7d103b5d50c17af0e791e2c70eed3de2b091e646012"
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
