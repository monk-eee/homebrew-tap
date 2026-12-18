class Azuniverse < Formula
  desc "Optional local host for the az* emulator family: shared identity, CA, discovery, clock and UI"
  homepage "https://github.com/monk-eee/azuniverse"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.0/azuniverse-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f133b8343d931c8610ae00d752bc3fef5b2ed2957acadda4295f5303454b083d"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.0/azuniverse-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "e90714a154c42a9dbaa3367afe15d2d3d50c539276e06cecbaf940b9535eccd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.0/azuniverse-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d1d736f3c1bd482e3df13e3857bc40b6c8ef6a7f552e3b25bfd620804684727"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.0/azuniverse-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c17fcaf76fcbf963c40303e6da29907cf4cc31142b66d275cde9342538586afa"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
