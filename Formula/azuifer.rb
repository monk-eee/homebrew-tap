class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.7.0/azuifer-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "a88bdc7a3237de1c48108ab643995c9b3845898643e80631141f3de5990e5ee8"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.7.0/azuifer-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "391170433d4d4e8fb5cb152c0c6c30ecb273a443eaa3f28c2686fb491c2cf712"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.7.0/azuifer-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b586e5ea82fc427be4a347d9a6347c33fb993f6f5f22372a8f7e8f68c9cbcf8e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.7.0/azuifer-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78bd4c05b0ee3fb1184f4bc469bf484a5cf7db1a4ad4473ee5b61d3e95065828"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
