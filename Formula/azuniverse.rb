class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.3/azuniverse-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "8de426c46a8a6aab3d89c561fc08989d052a5c9150ca4ad7b688ad16c3cc6650"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.3/azuniverse-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "d5200f7c01ae85079376fc12b90871640fec6dd1ac7d66b7796ab6462e2b6079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.3/azuniverse-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9afedd6bbbea7013e08b01b7317300cd3c8836acf1a9d2544b6f50e91329aef8"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.3/azuniverse-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3a4e3ae3acdd7cd9116f4f34a33207b4481ded23554878a824a5fd4e3722a13"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
