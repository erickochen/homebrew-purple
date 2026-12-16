class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.35.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.35.1/purple-3.35.1-aarch64-apple-darwin.tar.gz"
      sha256 "566ae4383345bede63a57b15342546baf9d90a769dde55e9c6202d7108dbd943"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.35.1/purple-3.35.1-x86_64-apple-darwin.tar.gz"
      sha256 "d4808e83571ab1e8930604c38d66f40c7da72c449d7c97a3145f42eb112bee85"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
