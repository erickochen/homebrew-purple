class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.1.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.1.2/purple-4.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "100e1e17f7dff14a4d4a2791fde7a7f69f8178c85102131d1445145aba4d8ced"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.1.2/purple-4.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "f3b32a140120ec359e66c3d3806cf4a462d61669069172ed51a43c13161e75e0"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
