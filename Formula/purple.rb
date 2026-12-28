class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.5.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.5.0/purple-4.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "10e50bd14f9c35edc709f2f24e9e418278ea925a5123c4cd5c9c2b71998a9e51"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.5.0/purple-4.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cd64b09385c9cd5777ee75fc0c3c85733152e385973eb2719322c662ecec729"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
