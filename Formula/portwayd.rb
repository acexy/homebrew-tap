class Portwayd < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes"
  homepage "https://github.com/acexy/portway"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.20/portway-darwin-arm64.tar"
      sha256 "33a64e5508f321384f350a37bf11a1d2a32bb2915a577261ded71df5228c2b84"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.20/portway-darwin-amd64.tar"
      sha256 "2baa897f6aee17e2943caf87562f1ada6a50b2eee117e1a963a685d3ff81ad68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.20/portway-linux-arm64.tar"
      sha256 "ce4cf7acdb03b7e3bc39ddf723cf114c07473f7893e32fe0fb42e2496bd8c675"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.20/portway-linux-amd64.tar"
      sha256 "5e9c645fc8439d27b59b765c6510343ab7d3504024c090cfe5bb089959beb0a3"
    end
  end

  def install
    bin.install "portwayd"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/portwayd version")
  end
end
