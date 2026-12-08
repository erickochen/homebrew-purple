class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.35.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.35.0/purple-3.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "ecc349c0abf39468bc862da2706d34bb44fb7c9d20eade91a6610f44c8ad6f71"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.35.0/purple-3.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "9c9cb78a1868f62bd44d52dc99847fd96dd88820e14a3f9b78cdc55fe7d090ab"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
