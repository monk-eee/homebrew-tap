class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.9/azuniverse-0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "e70e62a528f05cb85d2eaf1b31ed459cef0ecac14d7125fa74024a07ce7fa364"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.9/azuniverse-0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "a2333e8f0dd498d99857f91ef6deb3c37bcf8b69405b08e9fc021ada6b489388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.9/azuniverse-0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40a72ad46db5f0372787f7391e8a492e506f49fabf0ed17f3a587c472e579670"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.9/azuniverse-0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1da67b77876e75815346eff3d28ae39ee06612d6079ce9ca4f1812f58b39777b"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
