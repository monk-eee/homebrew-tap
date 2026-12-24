class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.8/azuniverse-0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "e2fcc09d2f94304b982f0f03ce9c7e2927d97b486b9a122f0c0e275962e56247"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.8/azuniverse-0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "8832dadb660fa98446fa64e1c83f42a1d7cd57ce049ed1867fbbd8110caa541f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.8/azuniverse-0.3.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d98f5192301b1db8787e48fce6f52dca792fd2cc4314b1e5915275339e2ff70"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.8/azuniverse-0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6745374237b596a6977baf5575a7cc511c0d4ea6e263178b5843386b90dad14b"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
