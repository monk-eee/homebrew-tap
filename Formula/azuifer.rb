class Azuifer < Formula
  desc "Local Azure Storage data-plane emulator"
  homepage "https://github.com/monk-eee/azuifer"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.2/azuifer-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "d045d5dab77f07581125184f8e6a70c0b72cd71811de946803286a05c5383373"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.2/azuifer-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "da1467549eb885a5cbd7d0531de9b71c9ef0328d70cb94aaefd435463b01621f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.2/azuifer-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "501dc8fc5df4df839186fef17e577bfdd42f150cecf917281a4edbc67a19033e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuifer/releases/download/v0.6.2/azuifer-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "661521b6476f90f3180f50eaecd36d6e07661f48343b9449a79133e647fa1457"
    end
  end

  def install
    bin.install "azuifer"
  end

  test do
    assert_match "azuifer #{version}", shell_output("#{bin}/azuifer --version")
  end
end
