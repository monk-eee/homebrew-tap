class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.6/azcipher-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "9b47f7072bb90f5fb4adc6c766cffd25a837ed497b52a4c12509fc7942b1a665"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.6/azcipher-0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "b9cde10d2397204421ceaf06afc6cbc602d8a4bdf0894598353b5c49ec02c37a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.6/azcipher-0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c9f2c376d8d732fb89d1fa4698b67b9693efa5123dd50171a8fc132f46a0ffd"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.6/azcipher-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7441daf9f5f9798d7500dae165fd8e9715ea833de341dbe531c5c232f886c3ec"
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
