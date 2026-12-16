class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.0/azbus-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "78e8eb16c5d5f50c0cb00124417d694219130a2ba473c6277beddac015668167"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.0/azbus-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "be7e790124b6ba984cbd1d710f4f90dcd34478341b3eef20e7cd05a5bc3d1ec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.0/azbus-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4297320d3a0fe0d725a914ca2b3d18a081fd90877f6891b75eecba1f5d55d08d"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.0/azbus-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73ca3d9c4b1dfff6fdf2e9144abf488dc706eddfbb4b446a5742424015e99706"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
