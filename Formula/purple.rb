class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "3.40.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v3.40.1/purple-3.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "8d519027561f026550d0dcad4bffbf30dea19d46ca85a342fb97b31d4e58d568"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v3.40.1/purple-3.40.1-x86_64-apple-darwin.tar.gz"
      sha256 "93cac57efdd77099a0b691428ba787e8719d4e4965fb502ec37df36af29455a9"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
