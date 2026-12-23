class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.7/azuniverse-0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "c575cd68c3b98d467357e971e2369dc2631866a9deacdd9748cdf390c046079e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.7/azuniverse-0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "aebf81250f9d8da261c16cc786243e2c7aa4e0c1435c289fa2efc1de47acf4dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.7/azuniverse-0.3.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98d7cf78e7b36cba78d070418fc64e180454bcd1905a7acaec7e9be7c41c7ba1"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.7/azuniverse-0.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aac84709506c23ff700abd4c71743236e9d1e256b4a00031fe34b489076ac7f6"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
