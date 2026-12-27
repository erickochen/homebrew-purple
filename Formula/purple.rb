class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.3.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.3.2/purple-4.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "1304decf41d593de96d8c683c66f7f79233014cfedda4e062bb2c37ebab3be1c"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.3.2/purple-4.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "0b6039cdb382f0658fc454aa46255f1f3d6b427de099a74259a9f4ea385122e3"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
