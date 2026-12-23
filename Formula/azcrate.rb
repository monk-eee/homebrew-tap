class Azcrate < Formula
  desc "Local Azure Container Registry and OCI compatibility facade built on Azuniverse"
  homepage "https://github.com/monk-eee/azcrate"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.4/azcrate-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "901fe350e3db02d0bf4327895d6c6046253f06cb366b2ae19b2055c6cb33347b"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.4/azcrate-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "d1f37f132d82d705fc0c6258bdf71884b243ae13523bb47c0d57358b11d269c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.4/azcrate-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a95be3b854f461a804923ec183258aec74e6fb00fd184ff473d5b416dae84af4"
    end
    on_intel do
      url "https://github.com/monk-eee/azcrate/releases/download/v0.1.4/azcrate-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c402e4409561eb9511557bc6a672adec13e0f5a8e3dc20d2ebad61103e8c4b24"
    end
  end

  def install
    bin.install "azcrate"
  end

  test do
    assert_match "azcrate #{version}", shell_output("#{bin}/azcrate --version")
  end
end
