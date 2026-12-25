class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.0.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.0.0/purple-4.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "19267891f0e07cb054c486c6bc59bb5ce272a4ca5697ff584dd457fa08c17327"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.0.0/purple-4.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed3fe50d5160545168e184d0cb717d9f9c9932b60c97846faec8fe9822089346"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
