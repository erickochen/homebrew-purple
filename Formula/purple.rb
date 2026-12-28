class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.4.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.4.1/purple-4.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "3c58dfaee6a7e25b5027be56ffb2eb4ccbb9667ef7cd18904ae036b3377cabfe"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.4.1/purple-4.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "13600dbb9c85a2ec916bc25b29338bc3b0080430515941158f002eb3e96982b0"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
