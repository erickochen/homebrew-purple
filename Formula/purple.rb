class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.3.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.3.1/purple-4.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "fbe6fd186dc3b87900561bb40a21bdf843726b275afb57b5b5676457457249ec"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.3.1/purple-4.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "96d743684f5f782f2f50ba356189d65bbaf88de55f2f14bff31286a13bba3467"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
