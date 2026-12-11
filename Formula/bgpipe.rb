class Bgpipe < Formula
  desc "BGP reverse proxy, firewall, and pipeline processor"
  homepage "https://bgpipe.org/"
  version "0.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.28.0/bgpipe-darwin-arm64", using: :nounzip
      sha256 "ce429a18b774ab210a7ce10d54303a9cee88719fdeb03da3bbbba7a82865be36"
    else
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.28.0/bgpipe-darwin-amd64", using: :nounzip
      sha256 "5461e5b44ec473f8fd4f260ab06b78378e09e352b4aca7c676d73fb27297f8c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.28.0/bgpipe-linux-arm64", using: :nounzip
      sha256 "c02f895d8b0ed29242ac6533ea57835986da204b7425da61d24b853a013bc6fa"
    else
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.28.0/bgpipe-linux-amd64", using: :nounzip
      sha256 "8cc2615068f003a6a0a12e722102857d2b85fe672e1645dbca4dcc741799f8c4"
    end
  end

  def install
    bin.install Dir["bgpipe-*"].first => "bgpipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgpipe --version")
  end
end
