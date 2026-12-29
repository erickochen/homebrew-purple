class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.6.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.6.0/purple-4.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e1cdb7cab5aded7595bb2c7f2fab9843c19ac0ff99f35dda4ac96a7836febb2"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.6.0/purple-4.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b35f3621eec77b1f16ce22fbaa1865d63db87d1c3309251af0f7ad854b3269c"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
