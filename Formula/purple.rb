class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.39.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.39.0/purple-3.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "0f18d24ac47d0d78ccc3adf998ad158acab96c5d323e32995b972228c4208c49"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.39.0/purple-3.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "76906e6017a67d358558db9975a097e64157545d46ae4c651d7a7ffd25838fb2"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
