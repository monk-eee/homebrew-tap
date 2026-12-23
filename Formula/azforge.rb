class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.0/azforge-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2d3f39f714a61a6f78baa14697999d650d72d8bf2f17ed0c01816452272d617"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.0/azforge-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9d693b41516d0a787f54167505c8e73a3b0273eeda57a01128c68f8b156a624e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.0/azforge-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e0fc9d9c81f6b815188450d7dd518e8b4bb7d41250e2242287827736af70415"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.0/azforge-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a1002a56d5658f9c013da969d0f6b2a94c7f02f94b33a3dc951c55e9ae0f839"
    end
  end

  uses_from_macos "git"

  def install
    bin.install "azforge"
  end

  test do
    assert_match "azforge #{version}", shell_output("#{bin}/azforge --version")
    assert_match "--data-dir", shell_output("#{bin}/azforge serve --help")
  end
end
