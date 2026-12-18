class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.2/azguard-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "e513f260fba8bd3e2637ba1718e28f6c10f98cf55dba1d0ef530c72e1ccc4468"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.2/azguard-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "023c51453484f90c21bef8e6120c428621c09607936f131f6c011ce8e84e3d7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.2/azguard-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61b4450940bd170cc274e9663ec8dcb08d556acc1bac60b50083722d9218f7ec"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.1.2/azguard-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "726c7fa2354a3fa55c7489cbc52d40d1ea26130464c7fc9d59ddf300fe279bed"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
