class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.1/azuifer-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "80f4fe2ed0d14b395f5dd8033cef5f89bedf0c1017ca519d490d84d28a554fbc"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.1/azuifer-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "ee7a269c08e90de9da777b5310b60b5d59c0feca840d9bf4bb24dd9adaf1fe47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.1/azuifer-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dec174398801103f5766c3c72ba0c046538f6c5e98d833266e0917721c074c89"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.1/azuifer-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b96a7c75d460ab1a464aef4ce36cedd3f29e70f782e32ad81ba1b27d2139f14"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
