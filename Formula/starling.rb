class Starling < Formula
  desc "MCP workload runner, conformance checker, and live performance dashboard"
  homepage "https://github.com/monk-eee/starling"
  url "https://static.crates.io/crates/starling-flock/starling-flock-0.5.0.crate"
  version "0.5.0"
  sha256 "3bc40f58133844b7d967975645286b35b256e4e9b996e43bdc49072af0b519ec"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starling --version")
    system bin/"starling", "demo", "--duration", "1s", "--report", testpath/"smoke"
    assert_path_exists testpath/"smoke/index.html"
  end
end
