class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.40.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.40.0/purple-3.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "1d69401e91c23c7cd8a46d0b29fed2c8aecf8a6da8e740ad39b5903d2e60a4ff"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.40.0/purple-3.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "54307bd2c20938338b42447e6cebf4a74b1afe39e90fa13757cf606598c01f4c"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
