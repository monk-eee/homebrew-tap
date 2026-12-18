class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  version "0.5.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.2/azuifer-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "035656fbcfbda9667e3af3b76485ebf6e2aba55952ab88099edfd6f31916bd27"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.2/azuifer-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "a76e02fd7df70f8432d80aa07253f16e313c05d77fef906505bdfeffc7ba3273"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.2/azuifer-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfe4dfc747507d4e65064fd575ec34230a09c6223e4693b025d9fc7a7ed1997e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.2/azuifer-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec53d0122d9e3d45025fd95f590a05f8bb3dcb73ea6444c3fea964d5bbc48d26"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
