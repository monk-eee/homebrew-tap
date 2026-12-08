class Starling < Formula
  desc "MCP workload runner, conformance checker, and live performance dashboard"
  homepage "https://github.com/monk-eee/starling"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.8.0/starling-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a93bb6aaf349f8c9bfb8390571ac1c734a3b1c17bd47ca04922c0ff42e763078"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.8.0/starling-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "2391a61a93bf557d8026b833a44ddcc48cdb271f98eab9d90f9e146a99e2ca3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.8.0/starling-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fd43534040394574676e779d672c23d16071d7951314baf61a97f111797cbb9"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.8.0/starling-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28d603f6ee4c7eba74a8ab9563b6a029017fdc5e227b347fcb5a5fef1650434e"
    end
  end

  def install
    bin.install "starling"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starling --version")
    system bin/"starling", "demo", "--duration", "1s", "--report", testpath/"smoke"
    assert_path_exists testpath/"smoke/index.html"
  end
end
