class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.1.1/purple-4.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "bff133b0cb677523a2aee9528904457a666c2e9e98f7febf249eb4178e2fb4d3"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.1.1/purple-4.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "eda7d6461abf2f178d70741b1dd5a0cc94f966ad29e5c9aec5197021993669a1"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
