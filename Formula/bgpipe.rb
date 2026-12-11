class Bgpipe < Formula
  desc "BGP reverse proxy, firewall, and pipeline processor"
  homepage "https://bgpipe.org/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.30.0/bgpipe-darwin-arm64", using: :nounzip
      sha256 "d0bfd6a49afa9a195c5fc1653de23280d34df1fc1c75a3868fa7e447a7ac7a05"
    else
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.30.0/bgpipe-darwin-amd64", using: :nounzip
      sha256 "61294ac418aae00947cb210d18aabf6cb893fdcea3b21764d99c2c803659baa4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.30.0/bgpipe-linux-arm64", using: :nounzip
      sha256 "8655534cdc9d5f95ea68c5e9975a7bac8aeca9b91ab8ec1c78bd0dae5fbecfa7"
    else
      url "https://github.com/bgpfix/bgpipe/releases/download/v0.30.0/bgpipe-linux-amd64", using: :nounzip
      sha256 "1240f9e1bee3c9816a3c7a426882e2bab20d648a367b6e2f529650e3da63dbd1"
    end
  end

  def install
    bin.install Dir["bgpipe-*"].first => "bgpipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgpipe --version 2>&1")
  end
end
