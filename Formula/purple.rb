class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.3.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.3.0/purple-4.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "69259089f854e4fa0b5415b70a27ba45fedd21381652c9c38d3544d7932fe18c"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.3.0/purple-4.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a131fef520f6cec3ccde375c528c482aed509cdc0ce8aa45c9926bf9e194f30"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
