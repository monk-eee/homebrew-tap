class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.3/azbus-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "716e5b8e5d66994979f593225dcb716f6501c0831735171bf07b39ab8851808d"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.3/azbus-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "46f5ded1282b9e6c03ce5d17d4265f6c701fcfc68002b018a38a3affab52f311"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.3/azbus-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "004f300630a1918196c726333255fa11450004c5cba30e9348c9a1a736146607"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.3/azbus-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a34f83c48add4f033f52a2b9e6253d279172f5164533c72a838c5bdae153f0f"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
