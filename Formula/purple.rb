class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.2.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.2.0/purple-4.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "db2d208e993fd2c665ab85228705baaa27c824f93af4c05ae10cc37abc8adf02"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.2.0/purple-4.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "4da63cc268ddf27069b5c0bea32946b25cdd7e5ce4cf9d13b1bcf8512ff61873"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
