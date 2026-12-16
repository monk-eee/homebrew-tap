class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.0/azuifer-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c7527e9e1e28dce0a7c83b2eb547beabd11b1ad1ea59a2f21c0c09d5ddc93dcc"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.0/azuifer-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "2781b148b863d97f33620201738d708c41765d1665d5810e3e7c8045902ba2b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.0/azuifer-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bcd4907ecbf9b4dfd12b515b44ffadcc30d6fc178c806c97b004ab7475325fb"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.5.0/azuifer-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9aec6e66db08d203f39985822acc327b97ee97ee7e31f50ecdd6827758c007a6"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
