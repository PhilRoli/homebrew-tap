class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.3/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "1d406b299cacd0de1b7ebfaa5016c42a06c0e678d77ed0c6301ae15096148d9d"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.3/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "be02d3ba8d37f4835d29c78a2d0ecdc6ec5bc47abe3e13a1ea07a8600498bdca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.3/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "931d524e23910dedf435e3f16fd849ecc6934024f13745ef7023edcab38c60ef"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
