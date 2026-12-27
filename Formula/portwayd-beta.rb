class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.2.0.beta.2"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.2/portway-darwin-arm64.tar"
      sha256 "001b7bf03c33e43f36466abf8bca70a4844dd2b56d1af4472a2ce6e9fb09ff1b"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.2/portway-darwin-amd64.tar"
      sha256 "94a17a8a7b148c52f6ea3f788b7acc0786c062fdb5a4f5a6bef99e1b2dd509a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.2/portway-linux-arm64.tar"
      sha256 "562dacddadd54e264f304d05a332a4cdffded0802d34818bfca1aa3d3b2f0b2f"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.2/portway-linux-amd64.tar"
      sha256 "22a7fd5d920361d91ef45acdd408817c6f0411932ea7fcb601e863edc7d417e6"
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
