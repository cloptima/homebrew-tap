class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.26.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.26.0/cloptima-cli_0.26.0_darwin_arm64.tar.gz"
      sha256 "3c877e0539f1c28343357df76216b592337a786ecac2e7ab336c6e81d44f9961"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.26.0/cloptima-cli_0.26.0_darwin_amd64.tar.gz"
      sha256 "b2af03bccf67e2221990158017e976b30d3268da7860966dd07e0c3e9d8346ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.26.0/cloptima-cli_0.26.0_linux_arm64.tar.gz"
      sha256 "5c005a51451827e696414d85a20e905d49bd92a4ddb0abb9ad707640e8c04fe0"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.26.0/cloptima-cli_0.26.0_linux_amd64.tar.gz"
      sha256 "58137f251ea28019056214df1de36bcc951adebcae0187fbc16726f32198027a"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
