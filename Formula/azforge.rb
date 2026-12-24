class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.3/azforge-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "c3e95d6b674567c7cd3836946c66774e997c5c7e796d7bec8912d5199b4fa943"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.3/azforge-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "0e287e32c0ed8a9d71d56169f44287f1c4d9c2919ca2e1e857db2c61c7c6df77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.3/azforge-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da6efbdbf3bcb5e31a81657d92328f978398090e5971e48fdae7e1fc8ae86aed"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.3/azforge-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "642c8fc03df5178f3803a51095387da9d108347b68e86dc1e06ff69acd3e4eb2"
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
