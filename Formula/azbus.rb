class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.1/azbus-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "905b9d172d082b81a4cf46d9e1dc26d43eb28fe6f1652e79e4d3fc7b7fc6cad3"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.1/azbus-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "ed8a70bd95ae0892597f41a8209bd49841499d9f8e2eee30e0bbcbfd5a17a92f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.1/azbus-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cfc7ebed351d74990917aa61725bc9ee40f070288d1377942dee2c3b98a9340"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.1/azbus-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12292d904617f74620c241cc9cd696270614888283f95e213ddbdeeb64a45b77"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
