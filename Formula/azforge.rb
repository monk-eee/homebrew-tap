class Azforge < Formula
  desc "Local GitHub and Azure Repos emulator backed by Git"
  homepage "https://github.com/monk-eee/azforge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.2/azforge-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "326503f373682a23b4f98eccff6bf92bb1b328819d7a3139491dd40a5dc58c51"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.2/azforge-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "0ac393407a8f797924f78668b339f2b502961a9437dd7ea1c90d63cf97e8710c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.2/azforge-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21dbd4b2c356f6e770e05ae9a986d737506d283eeadcf0f93dd03c33f534f43b"
    end
    on_intel do
      url "https://github.com/monk-eee/azforge/releases/download/v0.1.2/azforge-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce1afcfbef42b770ad7b667be7b9d7b3bad566a0ef344d086eb4db5184e4b6b1"
    end
  end

  uses_from_macos "git"

  def install
    bin.install "azforge"
  end

  test do
    assert_match "azforge #{version}", shell_output("#{bin}/azforge --version")
    assert_match "--data-dir", shell_output("#{bin}/azforge serve --help")
  end
end
