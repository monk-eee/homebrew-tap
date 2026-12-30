class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.2.0/azcrate-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "199f1e3835dc205dbfc7405feab5f909f56083ea6c96af5af65dfa4e6c2e9fd5"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.2.0/azcrate-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "06b36303d67c9e4b4603878c881e479c040c21cb3363b4556c3753f8c6eddbe0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.2.0/azcrate-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60a59c9c760de3dbfefd686514e8e2d042618db7c023f570e0262e60752695c2"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.2.0/azcrate-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c68ed31a1c654c98572620dd92ceefc3b3cb5ab64e426d09bfa231901d3460b"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
