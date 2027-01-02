class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.10/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5f85eafd24ed281fa810d2840d92a506dd69f66b15ea59c85ec09c54ff11e300"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.10/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "175d87c1bbaabb28d8a02315324aa24e405efef6a38c4995665134f1b63dc689"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.10/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39377cf60d5bda8d3d288183735416673f5ec1f0856dcd10c223013713393586"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
