class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.35.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.35.2/purple-3.35.2-aarch64-apple-darwin.tar.gz"
      sha256 "345c8914a5acd03a3f17d08fd735e44f226d4a4ba1642287473d22e02adef9a7"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.35.2/purple-3.35.2-x86_64-apple-darwin.tar.gz"
      sha256 "d00c28f7c55bed3954c6b8fd852828994b6d247771e9efeff61ea748960a999e"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
