class OebbMonitor < Formula
  desc "Terminal UI for live ÖBB departure and arrival data"
  homepage "https://github.com/PhilRoli/oebb-monitor"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.7/oebb-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "851c7814bdc3448b65f90b8b0ffe1b3d8fa26e585e34e0a81db0399982d1f8af"
    end

    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.7/oebb-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "3f1b658e2f57d9f13cdb6df5c13c2836f095f042c0641e4d9d42e9752e0df85c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PhilRoli/oebb-monitor/releases/download/v0.3.7/oebb-monitor-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f929138ead6b5eb1c99462d36226f3e1873efc15a9834b3d899936d4763eab17"
    end
  end

  def install
    bin.install "oebb-monitor"
  end

  test do
    assert_match "oebb-monitor #{version}", shell_output("#{bin}/oebb-monitor --version")
  end
end
