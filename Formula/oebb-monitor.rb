class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.5/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "15c5bb4b345a717642524abf6c7b6e154c05851ac7bea82a4e05f1c7ca04c614"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.5/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "dae19f2737c1a3235b9b328850b75759dbc96cb3c1327ff68a3dea22a51edf83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.5/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e64819d11c0e485d80e497c448b184ea5b64a2fc788368fb3e39d700c31610e1"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
