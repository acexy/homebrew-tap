class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.1.19.beta"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.19.beta/portway-darwin-arm64.tar"
      sha256 "0f2b5dcf061815a4bb2683a4ab4115d3785f1a004f4a9011015464d1a4c3fb26"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.19.beta/portway-darwin-amd64.tar"
      sha256 "f9bcbf02ebf050746bd53722e5c909299d31665529bf2e48a9419f6738befead"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.19.beta/portway-linux-arm64.tar"
      sha256 "3a7d58b9e7882ab98c01c447f0914f424f5b5e707b2f3483c796ea0c01ee58fc"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.19.beta/portway-linux-amd64.tar"
      sha256 "c1d76845d643d317c4fd3ed4d59aca636559729f44f79acd9091c7682b4973f2"
    end
  end

  def install
    bin.install "portwayd"
  end

  test do
    output = shell_output("#{bin}/portwayd version")
    assert_match "version: v#{version}", output
    assert_match(/^core-protocol: \d+$/, output)
  end
end
