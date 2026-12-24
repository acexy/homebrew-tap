class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.1.21.beta"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.21.beta/portway-darwin-arm64.tar"
      sha256 "0197daa0b740bf4f2cdb952a63fd70d7961cdc994d508ddc6515da73177612be"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.21.beta/portway-darwin-amd64.tar"
      sha256 "acd5657b16443c838b4e1ba62c8ffde3cf3990dfb595cc5b2911fc358f33a212"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.21.beta/portway-linux-arm64.tar"
      sha256 "25cf9cfa82b11c6c62c8e598bf755286744e19e75cff68a666fcf5f25b99c0ce"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.21.beta/portway-linux-amd64.tar"
      sha256 "5bfee42fdb0fab6a5cb95ce824c4bb9528612c63556362b0a69710730b9b22dd"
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
