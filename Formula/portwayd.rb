class Portwayd < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes"
  homepage "https://github.com/acexy/portway"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0/portway-darwin-arm64.tar"
      sha256 "9231358cf4546f928dc60ed731bfaf168de3013e389b99dbc4c66d79cabb5c1c"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0/portway-darwin-amd64.tar"
      sha256 "cb9a73f3a2ea0072a2f84cfd5efeeddb01e10bfc7c807a999b3094db4b1484f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0/portway-linux-arm64.tar"
      sha256 "98312f5f26dc6e19c72a5ef8f7a726143510127610fb44be683ad69cd21a1f80"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0/portway-linux-amd64.tar"
      sha256 "7301c78e6fdb89ed38d6a68292cc2193d69a72d9728d917f5270aa5f628af1c4"
    end
  end

  def install
    bin.install "portwayd"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/portwayd version")
  end
end
