class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.4/azforge-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "0f7f2f8622665ec1654b74d756e6f23a636496c1096fabb91c47e1f423f941e7"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.4/azforge-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "cc03fcda7cd69409c5d45e9d96f869d0b6ee1c1e5dbf048428908e0692dcef2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.4/azforge-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "599ddce2d731c8baf39d49697cc5a653d4cc010c267646b0d3ab67b544f4d7f8"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.4/azforge-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94482840c4c273d2a6497f53df92c4685cde8f83cc8301c569f1a7244f0d7cad"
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
