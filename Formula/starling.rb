class Starling < Formula
  desc "MCP workload runner, conformance checker, and live performance dashboard"
  homepage "https://github.com/monk-eee/starling"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.5.1/starling-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "f077185aeac8796afea64c86861efc02d2a06f519192c381bdf92f1bead34837"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.5.1/starling-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "e84cbfed903c65cb3d2888f805325b32b443bdea83d16e0613fd23ce8aaabb5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/monk-eee/starling/releases/download/v0.5.1/starling-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44f17609f242533587644aff817065c611476e0aa252e994c06f21dd67176d7c"
    end
    on_intel do
      url "https://github.com/monk-eee/starling/releases/download/v0.5.1/starling-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "681e0db01a1394b7ecafae5b1ec2af992454bf0d9c2ff789f30b8bb7d0f302c7"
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
