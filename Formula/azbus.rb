class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.3.0/azbus-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ed4046045054b2ab18eeb3102c473e839127c389f0e6168bb62669ed7be265d"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.3.0/azbus-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "99eabb69d38ebd8d85c601ebadff83e7f88197debcb508eaf0fa1049ff9869ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.3.0/azbus-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f03556507a6a608e3c4a79c4d729fe9b15e75aaa318f77585ac7f0652387add5"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.3.0/azbus-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a753b324321de275b689fb246799ea29bd2d4b505102e0350f6a80db6ab9db10"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
