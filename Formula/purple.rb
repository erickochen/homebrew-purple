class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.3.3"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.3.3/purple-4.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "995eed3d80192a22608381e45bb61d2064f9f03fac6c3fb6cda013b244c1923b"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.3.3/purple-4.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "758e19cd9b915a2c068b1d25c566cc2200f808f3766b37f92a871221d941c7db"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
