class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.6/azcrate-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "fa301c5afb9a417697ad56d44fff7346d7a1384ac1e1a9b7aeede96093aa199a"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.6/azcrate-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "a306814db2666695ea939490087511d1263e618200b3f02f338b852787dbb2a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.6/azcrate-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "996091261060e19c1f2862e4da2552897b1581052da8d9c571be30ae13567dd1"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.6/azcrate-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cd58040b744ba9df8e3b6a6baba5af74f0f415bf2c591ea0d35a4ed7b9f48a3"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
