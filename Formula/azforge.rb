class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.7/azforge-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "46e77c2aa15949918a49d03c1ba67aaddda5fcfff542acf7887580bf429fc5bd"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.7/azforge-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "8e19f6cda83c03d86880d328a93994684e87505bb3f1c813c27bcd21d9f79e6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.7/azforge-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "211328d5180b2d9b227bdeee4f54c285e81252b9344c6e379d05d31769e7dcc1"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.7/azforge-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a164719b3daacd9d693ab5c9a603a4c46356c7a30ad90d761d7f58a9565f4e17"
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
