class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.8/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3d8055e7998586e11020eb753b4ed9cfd1b99b2ac50222a429e75b77320d8063"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.8/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "5f75e1db2dfb894fa659294c85f170084c388354dc1c79c7a3f3d27c59a54982"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.8/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d159ab85aee5528a81b14792c30774a54b6253a983414fdaed617e880a67d0b"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
