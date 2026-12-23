class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.5/azuniverse-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "906693681534f7cc2e588288005e0838341f564c2f22ee866ff58d27bf2385cf"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.5/azuniverse-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "da314ad7c1d0f6afa8fc497d2d92dbbecfa0935b48b435be5d9a68532071d1f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.5/azuniverse-0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6c04de104ea56acf420ace9c00294e63c1a326e5dca021d2a377c56dafe1ecd"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.5/azuniverse-0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18d653dad2c96d23d0d8f1729741cdc77f71447c0bdd8d13e26ecb09788509cc"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
