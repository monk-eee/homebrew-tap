class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.2/azuniverse-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "a98fbc6769c9bbec1640bd64d5f504981bb059fc446c84608343f8798b4e20b8"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.2/azuniverse-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "8d119f2cea71f4d24e267be48a9258f6635599d1f0b6bb46b1de36e69e51d0cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.2/azuniverse-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6869a6f8360a82cf66477f4c44b09201afbfa7720fa0cbf9b4ca66e9eaa25824"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.2/azuniverse-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "117b6cf2ab6e4dfbf7802368350f8e6777b5a0adf36c390780603ca804d4e8e1"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
