class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.2/azcipher-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "3f954f96472389da9ea2c7eac6c26913b4965df5749aeadcee179266df09f6d0"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.2/azcipher-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "b92d71bb6bb5fbe07744ec3add1eb40780a57929a3c5352f16477267fc43c67d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.2/azcipher-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "510cf29f99aa70333bdff68515b436c0a7cc6283e1856f5c8133f493e99d4fa5"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.2.2/azcipher-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4e6235494401f4047b54181236d1cf157d5ff57f63cf7bcee0417cc9e3d2a68"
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
