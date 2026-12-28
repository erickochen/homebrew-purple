class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.4.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.4.0/purple-4.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "79862481ae8b98fdc2960cf77682b98565872127c80fafaaf9096fb0fdef94e8"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.4.0/purple-4.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "9e3d4a983ebfd4496bd96edf4b4e6631e353dc55fd422d71988a4bc6799149a4"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
