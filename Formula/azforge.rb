class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.1/azforge-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "4d0d9ef58a2f098f98aa54de1ff99143e6b5d40fa8a59e3e04c326b389570d5a"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.1/azforge-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "93035012a3f56cd7f22d91ccb0ca05403e6124d08ef5230e93e565bbefd3a855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.1/azforge-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60b6ab10fb264940a86ac4d9659c0368e054c077a27c32f774e31f5b2cf17dae"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.1/azforge-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cf9a90d40be93d94e4df924463577eb343b1ac634b4a22e15d3c64ee1fd10b8"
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
