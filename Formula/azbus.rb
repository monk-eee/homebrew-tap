class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.5/azbus-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "98dfa196d8bcfb34a0f89a830582f994aadc76c2d5215f884dad887d17cc8641"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.5/azbus-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "c9247e42b753a7cb154dfea12ceb9d6bb40d91110113c5ca93a793a128055891"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.5/azbus-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83f0d18c60189a50bf1bc383d19505fea4b4247460f5ef3134960529dd31020b"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.5/azbus-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60172b835b3f552837b4ec955800077635e71fe512b5722be06b5e98207a7dc9"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
