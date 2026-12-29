class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.5.3"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.5.3/purple-4.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "ca2d77d8f443698784e6be26b6497d139490d2b21b8e45f2a8c0c179bb351358"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.5.3/purple-4.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "cc1e35b6290187f9bb838f641c27abbe9da9926ddfe43656e62dfdc78f1e2406"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
