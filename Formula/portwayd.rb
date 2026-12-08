class Portwayd < Formula
  desc "Lightweight connectivity through Proxy, Forward, and VNet modes"
  homepage "https://github.com/acexy/portway"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.19/portway-darwin-arm64.tar"
      sha256 "95b0a938eecb7c70b2e1547c15a627f686a8282a9a97f07a889a8cfa5842cc8d"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.19/portway-darwin-amd64.tar"
      sha256 "605db4bae2d0a042ebd31111b488d01bb981f8afbaf2b569f663394f69ef7475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acexy/portway/releases/download/v0.1.19/portway-linux-arm64.tar"
      sha256 "0423bd77302d093272b2e45fc235cd78bce62ec20b2aa29212ac6e76f59829c1"
    end

    on_intel do
      url "https://github.com/acexy/portway/releases/download/v0.1.19/portway-linux-amd64.tar"
      sha256 "6fa5e0843c93daa00599a230920134da5ea7a7ba3f8620703429faa1d6478719"
    end
  end

  def install
    bin.install "portwayd"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/portwayd version")
  end
end
