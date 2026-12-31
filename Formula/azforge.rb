class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.6/azforge-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "2ec408822bb454e824359c28961d1a0078edaed8bc7bac83788c41aa33d48c88"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.6/azforge-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "18e44a59ba56ed6da4e6dedc4e8a4faea09c07d5b763c6698a60e049c44e108f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.6/azforge-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47b6f715e57c646deddbeeee210aef73a31d73b707fa9daa20fcb4373c54131b"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.6/azforge-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f47c4ebbec96e3101ef23fbd8556d54ef189efbcccd9095335742a27e5747de7"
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
