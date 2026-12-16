class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.1/azbus-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7def69ea6f8fc4d665286918af05457b0d921bdfe3fedc9045b2591ae6e5e06c"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.1/azbus-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "f42e3828cd7e156d9a195653880334c522033704d7f348dab4bee58a1cdbbd43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.1/azbus-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f443779a550464405edff3e6cf3e4bc695462fa629aa60e5e4af67e93615425"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.1/azbus-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3bba93cdcfcfd051888aff103507e6db69e3c225718307184cafecc290d0545"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
