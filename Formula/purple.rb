class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.36.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.36.0/purple-3.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "d3d9f17d7053c220930b673374bb331ff0532d9fcae08a82770f713efcab5e33"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.36.0/purple-3.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc95508c26bbaf484be73c80186f8b44cef79af2a94d3e42e1321f543a5af823"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
