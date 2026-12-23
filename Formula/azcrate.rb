class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.5/azcrate-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "c37f584af366434d67092aeb56c432c7e4e7be8300e3a8c378a7e6c3c58013ed"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.5/azcrate-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "5857d067b467555a7f94585949fd8ae71189a246933d4557b2b8e03783120db9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.5/azcrate-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d91f098d148c6de56bd03815f923a61440295a7dcb95f396cc491e58cea07014"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.5/azcrate-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af1073a3d2dd202b9eaf6359cb55ddea743e59f747dd9b1e89c3cc9ea969c4a3"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
