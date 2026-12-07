class ProxyCtl < Formula
  desc "Manage macOS system proxy settings from the command line"
  homepage "https://github.com/acexy/proxy-ctl"
  version "0.1.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/acexy/proxy-ctl/releases/download/v0.1.0/pctl-darwin-arm64.tar"
    sha256 "84bfccdc19e76d58a7f7aa716f81e04271dfc1057ddddc4ec669d34b4826e44c"
  end

  on_intel do
    url "https://github.com/acexy/proxy-ctl/releases/download/v0.1.0/pctl-darwin-amd64.tar"
    sha256 "1333c14e20256b21a32233b6f07d270865e244572322c049216d1a9f62d3f094"
  end

  def install
    bin.install "pctl"
  end

  test do
    assert_match "pctl status", shell_output("#{bin}/pctl --help")
  end
end
