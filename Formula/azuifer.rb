class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.3/azuifer-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "051330f802e599bcd7b3a0761568ece89cd539f1349e13a11e6ba5a7f9fa696e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.3/azuifer-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "c086ffb50b8a7c3c00465fd436909c6db381ef014369e52e8fcc7c9392444708"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.3/azuifer-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bd308b74b16488bb33e60349512967bc0d0d6c66853868ac915e4da37091000"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.3/azuifer-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "647961ecb2dc7198169b1c5ed17455bc26c6df56ed39e68334e8ce16da3f7b28"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
