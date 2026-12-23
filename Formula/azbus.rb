class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.4/azbus-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "09c25b1fb14bb7526f576a249f3d1f45ca44f9620e0ad771a6920e18bf215ebf"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.4/azbus-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "8aaf92518c84d85304d14abc36ffa3df46a02e67d5adde301e48dceb374e2014"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.4/azbus-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6473189ca768c7368d9e9e9413f71bf3bcc9a5db7dc6470eeaf2730effdbfdfd"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.4/azbus-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "530b2bb19fc7d64e03484e2abfe4cc38fbba99b6e117b2629a815998d78e7bed"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
