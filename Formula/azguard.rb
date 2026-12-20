class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.0/azguard-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e73a9b3fd90925b0f0d90c19d82ed59800aa97e2d27091d4632b1ffbb8b58061"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.0/azguard-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "c89e80b71fd62573fb211f849510717f3c20aa56a33f150f3d3384d86194b36d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.0/azguard-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d99f85a8318891d52796e53a2bcc349d1a40ece701c51e21f61c355e9bc5815a"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.0/azguard-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e8241f45d1132e3dd6004028d06004b956d431f797b27141e74d2aee68f6087"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
