class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.37.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.37.0/purple-3.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "80793c9b7512128d4ebb8330d810eaf3cc7a3b0b1ed2cc085f35d3e8374e294c"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.37.0/purple-3.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "5384c41d989b6d9938efd63f7913229e9c586c5bcdca32a89334658aa75ffc82"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
