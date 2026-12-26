class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.9/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "490825ad8146f6d411df9427f28533071d83e7f4d7596f72e764e5209fdfac53"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.9/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "57a49851f016fb3be3e3c75b9dc603171441fa2e095971f5de140ff9f9abaf8b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.9/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2660e24464b2948e65b2b94925a5deafa75604b0deee611d126c0cfef207a0f6"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
