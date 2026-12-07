class Starling < Formula
  desc "MCP workload runner, conformance checker, and live performance dashboard"
  homepage "https://github.com/monk-eee/starling"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.6.0/starling-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "7548fff7bc219fb61d84c75dd75fff9e5eabd040f5c46b24f04f088aa70a004f"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.6.0/starling-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "52528764e844a2ef85cb02d051725613b60551c266d7648d917e69452b932b3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.6.0/starling-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f055a55c7920aab6f4f87480479896e8513ddc324a5e9b3f00a2d9dc69b44aa9"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.6.0/starling-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31c4948868b374b3554faed194ed79bf9afe17dde93e227492d5f38a8a074ef7"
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
