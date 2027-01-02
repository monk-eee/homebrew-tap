class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.1/azuniverse-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "14fee7e1412c467d4c7399eae05c0c780571897cb93c5c8b4eac737a87da765d"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.1/azuniverse-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "040e50fd4b336b0f00b3edc424d7f270736f7a455956d4684757886482340468"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.1/azuniverse-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3313e67465dd7fa3810666654ca09b9aa426f43f4d993ff41de2605ab7ade8d3"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.1/azuniverse-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9647fe462ec283d9b87e9f36c22189a9c433c14ffc3c9146d1cf99efa4607611"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
