class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.2/azguard-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "2ac97d4c034a0d456b2542bdd1b36d1ede312b8dcd298b76b6491767c30a2f1e"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.2/azguard-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "08a3ca4ad12125fe8ce31851707d92899802764c04a657548897c23b6658d63f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.2/azguard-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f4049852322bbee0c1f0dae71051255a54ad34d4a6c83862d7b02309294b794"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.3.2/azguard-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76599fe10b1f008e2326b3f2ddc56109fd4bacef056b2c94ae42af390d0c5bed"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
