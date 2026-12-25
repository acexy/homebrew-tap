class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.2.0.beta"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta/portway-darwin-arm64.tar"
      sha256 "e5085b7a1ad0d28df6e59b03af366a8b9c2110ccffa65c874a944f244294bf11"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta/portway-darwin-amd64.tar"
      sha256 "f325d1213960cf7e60197eee2fae4491218abadcc4962b93288444a3731580b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta/portway-linux-arm64.tar"
      sha256 "b56ebe214292632f84b4337dbb28e50b722aabf73d3db986aae41e2e3051d1ca"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta/portway-linux-amd64.tar"
      sha256 "877de27f70d6307f878133beef8c7f88dd8b06e86b714cb897e4a439bc920e70"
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
