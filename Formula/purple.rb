class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.5.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.5.2/purple-4.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "621160e09ac63c422310a02c39c6a1b8991555b9403016e5b5274cb90a6abe86"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.5.2/purple-4.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "4c4c6789a8f945b0ec8527a1c0cf3b3952adef1684e707f93832bfbbd540f0d6"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
