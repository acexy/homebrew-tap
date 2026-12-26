class PortwaydBeta < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes (beta)"
  homepage "https://github.com/acexy/portway"
  version "0.2.0.beta.1"
  license "Apache-2.0"
  conflicts_with "portwayd", because: "both install the portwayd binary"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.1/portway-darwin-arm64.tar"
      sha256 "fd7c3289751e78f2cb469de6ff43693133821ea71ffdd76287eb20213ee08de6"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.1/portway-darwin-amd64.tar"
      sha256 "80a9e18ad327c7b8d99a13317745f8496a7c31b07263f0d45478a638e1b60d93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.1/portway-linux-arm64.tar"
      sha256 "6402755ba41e7773205c45d375ea1b450206b20dde64e6f09b937c41eaed3c91"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.2.0.beta.1/portway-linux-amd64.tar"
      sha256 "5ad63eda7b0e7c22dd39976cab9e3bdb7fd5fe075bdbc0f49bc2220f96ade8b6"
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
