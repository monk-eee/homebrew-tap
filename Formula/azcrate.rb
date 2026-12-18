class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.0/azcrate-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "03dca96a7700446d362dc0512320431a41d0546167a43e47da68a141f9a1bf4c"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.0/azcrate-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "82480eae32d25783d905b34b0bbd2b279f76233ec9b24440902c3a48bf97c7aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.0/azcrate-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad4e80dabb8ada56e984c9eebe4355c8cefadf0085525060ec23ef0fb2da8e6"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.0/azcrate-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2259f06f0791ddc136b796ed773fd726dd0436ba73cebeae8babc50f9f23aed"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
