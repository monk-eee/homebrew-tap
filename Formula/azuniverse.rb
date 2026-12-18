class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.1/azuniverse-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "fed855207a0cf8d07b98fe0d664a3cd7759f853e12976870328f0c0176b4fd6a"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.1/azuniverse-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "7561b94f4ed2b46102fbbad57473a570757be0eceeaf4e1650ffe3d0abec8d44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.1/azuniverse-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "096c912e0572a6782f2d18fd4c8ffa6f6dcaa888457b18c351ac654225298af0"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.1/azuniverse-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da1f4a708358ca219c8fe1163234b23a6704b990fd18269607b0957c71dd3d5d"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
