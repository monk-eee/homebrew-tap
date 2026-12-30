class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.5/azforge-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "e0333f47e61bbcb871c356f5a4668fb2af4451057830962c119aa700cfa013e4"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.5/azforge-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "6158c7b8c6d906fbb9846f310db3f634c44367635b581837446233e2253063c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.5/azforge-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e375e453395f4a4901aeb913d530fc52d46c51799e0bcbafb752e256890c83c8"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.5/azforge-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88c0ba7682f877fe0ef22424c2fa46a8a5adec528cbe97fc35e5ccdfd0c71fc7"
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
