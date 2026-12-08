class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.34.3"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.34.3/purple-3.34.3-aarch64-apple-darwin.tar.gz"
      sha256 "07cf8c441bf2d035bfcb64a8f3ba3d2e03e3814451527f28e5edaae02e12cc10"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.34.3/purple-3.34.3-x86_64-apple-darwin.tar.gz"
      sha256 "7249bc18d5e54f8d0ba1fc5306e83842898afe49f3eb26fb28cbb1a55d1a8a89"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
