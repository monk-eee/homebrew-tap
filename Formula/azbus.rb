class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.0/azbus-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "60ea6b095ea9e137b054d708ffb0732920762a0b0de0b10b21baa933d6d6d5a4"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.0/azbus-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "472c9db80a70d7055adc8aa8521fe9fa66d3e23122377236ceade6ca4599cd9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.0/azbus-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76303c3603318236ce84e10026183238dc1e30bdfa732f0f413f7c54aad92a37"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.2.0/azbus-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6654c52a0aa04193fb929ff72ed111688f79e714cc03078f85e71cae5a089da3"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
