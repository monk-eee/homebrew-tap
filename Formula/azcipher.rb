class Azcipher < Formula
  desc "Local Azure Key Vault data-plane emulator"
  homepage "https://github.com/monk-eee/azcipher"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.3.0/azcipher-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "73936b49461a34ff7ffddd1e3f57bacb44a6a3ae6267503e58623fac3ffd7f4d"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.3.0/azcipher-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "4e49a59368b93ac72008a5f440274f5d7f9acf922d1aa31dee9d0cc84bc5233d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.3.0/azcipher-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b9a8a8c32761f09e22ce4db274651d80542f649bbb62e0e54b7c0581b0a5d94"
    end
    on_intel do
      url "https://github.com/monk-eee/azcipher/releases/download/v0.3.0/azcipher-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "784a2bc4a281d20551f05fe5433803c3b8fa6ca71e92afe15be5e16299a9d04c"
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
