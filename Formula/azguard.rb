class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.1/azguard-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "d8f19695c5b89505ecf588393345c51c06f43e6e8ab8f4947dabca0be2ea709a"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.1/azguard-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "5a7c892ee9a74b5079465f43c9b0cac86622b01856371acd899c8e9e35c40e01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.1/azguard-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ba9eeb34d10885cdac4d52792c1b29b12abd55c216c7c5aeae1492eac0a9611"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.2.1/azguard-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e94b720dcc14ae7da9f1c97ba7c9ec2f0eb25cb8e228d2e38c59b2820deabcf9"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
