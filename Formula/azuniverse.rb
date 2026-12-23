class Azuniverse < Formula
  desc "Local host for the az* emulator family: identity, CA, discovery, clock, UI"
  homepage "https://github.com/monk-eee/azuniverse"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.4/azuniverse-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "abf010fead25aa9d166873528045e2bb273504c358e074a4fe8137d6619d0cd7"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.4/azuniverse-0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "431524a41c302dcb433a7809e41d69f1945cf150f542f1b9b957f0447c71b75a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.4/azuniverse-0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be12b3a87430a25abd9bd1f737f30aced2360646458234fb738d2763263659b5"
    end
    on_intel do
      url "https://github.com/monk-eee/azuniverse/releases/download/v0.3.4/azuniverse-0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d479e17ee383c0506d29e71e9b6c5c088d1f275df9b0f88d59e717b49ac577cc"
    end
  end

  def install
    bin.install "azuniverse"
  end

  test do
    assert_match "azuniverse #{version}", shell_output("#{bin}/azuniverse --version")
  end
end
