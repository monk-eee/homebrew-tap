class Azuniverse < Formula
  desc "Local host for the az* emulator family (identity, CA, discovery, clock, UI)"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.2.1/azuniverse-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "9b7cc736b6e841a35a4e1867e6cb8406562cbb4957349b139c6db5b4186064f5"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.2.1/azuniverse-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "58f368e07cfe8516810cce87ae8ae6d28a50431701841949f26537cade052184"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.2.1/azuniverse-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db1368b7f6f812eb1e1e2f2e11bc6dc3df82d20a80ddbc5a5e46667d64342ffb"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.2.1/azuniverse-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fb3477ae7b5a023719b92776461875655720ac805463b6b60272383d0a15f50"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
