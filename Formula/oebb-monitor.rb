class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.4/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "255275ff503f558498741c9d0b9fc1f67b1ff2f58e01c004ef9a1e9333aed42f"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.4/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "e31f9b4594970e2c1d46f3e211687fe843ce7415438cd271dc28d75178c2a5f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.4/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "394d1dee5ca7d1e1becb9b09de8a51b9fe1a2f1f4d9d364fb66524089a75f252"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
