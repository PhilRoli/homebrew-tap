class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.6/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4de50c086d12dac8e0caea362f840506b685327b6d10ce82c3331a4127b50097"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.6/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "87255916e0334c945e1c81170ab4c2131fc9cbda96b09376c5df4c461d7410cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.6/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b65f569413440d0850ecc054155396bf160c09607b64793a82eb064a06fe7e3a"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
