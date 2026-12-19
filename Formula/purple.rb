class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.38.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.38.0/purple-3.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce6979374bc60af90b858d0893442b246ad36840b94f327788a1dbbc6bcb1315"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.38.0/purple-3.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "00c965078a56c3c84b93731205342d81071dceea5278df795267cc3e101dc2f6"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
