class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.2/azuniverse-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "61f2fb75f93afc4384504c71dbb4a3462c5c1cbadf4c47be3c61a07c383fce97"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.2/azuniverse-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "a6dd5c8d2f8c8c33909a845251df962c1c3020634fd24fb584f4c2c6ca6c811a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.2/azuniverse-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9a36904ae3e894cf832e2de2b4f22e21168c92a4f7e4fc2d86e51e0a389145c"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.4.2/azuniverse-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "186a07722f28ee6c69c8c9f3248453b04125996e47bc8ee30c27005cf3f5826a"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
