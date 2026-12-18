class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.2/azcrate-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "2cddc043310a5c84a259cea073c831ff914cc4f91e6450ff586d5fb21a7779dc"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.2/azcrate-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "4accd55370c9c2f146fcf1452b0ce9ca11dbf7f6436a4993262557af35f3e8a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.2/azcrate-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "020f9dd8983f3cef02381f7725589fb14de181fd1311cf6b5469a933166a6e8b"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.2/azcrate-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ca76cd1ca142bed182edf5c284a503f8c22ea819b6dfde99eba11f7daa5dbe6"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
