class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.1/azcrate-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "70a772c072292d8da37a7cbf8c0a9ed1079d116eb3bb8f5c59fd48f208859348"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.1/azcrate-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "6ebf7cac7e5c4f8727c8c2c910468bcdde255a0a8aff40f6f903b174e0a8f5c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.1/azcrate-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25150daf74006dcdea8e7849ab18c72c7408f0a28c9d8ecf0a6ee419b4ca71a6"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.1/azcrate-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "682a37d76534c6d00e3de1ce94cf24dff63cf412b20062dfbd50e6e44cb0fe6d"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
