class Azguard < Formula
  desc "Local Microsoft Entra ID authentication emulator built on Azuniverse"
  homepage "https://github.com/monk-eee/azguard"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.1/azguard-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "652a283b975c32f8b285baf9fa768ceb5fac24bae9ead4e0c19da87f69f0f52d"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.1/azguard-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "c3465c793031faace6bbbed99ccf79099ba0e5e5b4dfa1ae67ab1bd484631932"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.1/azguard-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "283731e979f04c9350da08deec4921fd9eb789231591673f0db4451450e1feb5"
    end
    on_intel do
      url "https://github.com/monk-eee/azguard/releases/download/v0.4.1/azguard-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e3b41a0262db3e4bede8abfcb149ba068392157fcb04555be2016a25abca7b8"
    end
  end

  def install
    bin.install "azguard"
  end

  test do
    assert_match "azguard #{version}", shell_output("#{bin}/azguard --version")
  end
end
