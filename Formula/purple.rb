class Purple < Formula
  desc "Open-source terminal SSH manager and SSH config editor"
  homepage "https://github.com/erickochen/purple"
  version "4.5.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/erickochen/purple/releases/download/v4.5.1/purple-4.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "5bc37fd8e23d1c05031c7da4aaff20803c7d81f8de695e14929529524eece429"
    end
    on_intel do
      url "https://github.com/erickochen/purple/releases/download/v4.5.1/purple-4.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "7cb7fcdf0b7eafb9b28126fc9e0952216cba38f4be762970b7bfd78bc766710d"
    end
  end

  def install
    bin.install "purple"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purple --version")
  end
end
