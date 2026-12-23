class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.3/azcrate-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "4c833c20c60173fa4de381779b4773d357ef2167922c4dec10eb3756a0f408e6"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.3/azcrate-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "3bfd8c701cc8bf0a919697f8e6249b2a84af2665f13fed875c68b9369f5e734e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.3/azcrate-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8df68f2ac1a571bac1b9f3f31ed91de375751ba6aead2ae338747d479d486bb9"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.3/azcrate-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ea2fd8e38ab28d322ff492be8752e437c56f7b46f5abe7724b5c59ad3068c13"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
