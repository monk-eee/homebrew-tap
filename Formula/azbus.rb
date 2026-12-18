class Azbus < Formula
  desc "Local Azure Service Bus emulator (AMQP 1.0, AtomPub, SQL-92, sessions)"
  homepage "https://github.com/monk-eee/azbus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.2/azbus-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "98f3cf51cc505f66aff60bf3e3ecc8dac06ed64179f37599d54c2116f99da166"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.2/azbus-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "198fbb13d8f6117befb5abfd0517b2383fd5d3f86a764c18fccdee33bd788679"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.2/azbus-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46eff6473dfe377554635975167b45ecafc23b23dabd926a7c754f8cb0720acd"
    end
    on_intel do
      url "https://github.com/monk-eee/azbus/releases/download/v0.1.2/azbus-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2efdb3948af71139e25d636f5ea8754dccdda160000ddd3d5f0fd67464f38283"
    end
  end

  def install
    bin.install "azbus"
  end

  test do
    assert_match "azbus #{version}", shell_output("#{bin}/azbus --version")
  end
end
