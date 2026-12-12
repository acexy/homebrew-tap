class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.1.20.beta.1"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.20.beta.1/portway-darwin-arm64.tar"
      sha256 "9ed66eb63a9bfdda0ff1db5f2a76add0b428f540fd59674181a02d6aa8179d0b"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.20.beta.1/portway-darwin-amd64.tar"
      sha256 "5b6df186a4ad1250d02007a411109a9313ffb99fb5d06754123416a0ad5b5cbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.20.beta.1/portway-linux-arm64.tar"
      sha256 "754ffaf44b0e09a783b7ae793a4963f08ac218b93a95a8369ef16c10d66013dd"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.20.beta.1/portway-linux-amd64.tar"
      sha256 "77d1f2072953acf08f6ba834c904a514ae6dd1af969b443d992b173de7f75603"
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
