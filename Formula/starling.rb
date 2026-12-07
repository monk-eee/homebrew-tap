class Starling < Formula
  desc "MCP workload runner, conformance checker, and live performance dashboard"
  homepage "https://github.com/monk-eee/starling"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.7.0/starling-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e7decfbf1503d757ac5687bca95da1e7edf21675e1bc6ca2a46a37063556518"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.7.0/starling-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "77c0a7c14a97b8aa20c877e60e80c7f127a98a112e50052cca3fc7c448dfe4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.7.0/starling-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17953827d31062c2914c43eecaa22e605b0e5910bec77f53942bacce290c83c3"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.7.0/starling-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db5a487e64e6d357651200751e06ebd7a7b288301db03d3df9d921794908125a"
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
