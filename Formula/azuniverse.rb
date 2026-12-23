class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.6/azuniverse-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "c68025187424315dbd62be5a72dceeff86c679505e9842e4b2404ef7c0fed11e"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.6/azuniverse-0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "3808bdcec69c01297f6f0ef759cb9358f459f9a515df4e0c4ecb28a0ccccb603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.6/azuniverse-0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e0142156e36ba8d7681571b27e643885cf9ac534d588550a7a4838386a19e14"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.6/azuniverse-0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "991dfe607b0ca29a757a2ec0ffe2c86aa5e116f68d87e4f5508e6c865debe5fd"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
