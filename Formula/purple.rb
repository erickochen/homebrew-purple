class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.1.0/purple-4.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "89bd9d2d10b590323a6aaf184203c97237f7108608e67a935aa1e89134e8ae05"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.1.0/purple-4.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9a25468127a93c99f7605c700237f5fdae7473310a144fd880aa4465a6195d1e"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
