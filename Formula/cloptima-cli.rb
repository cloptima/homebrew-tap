class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.22.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.22.0/cloptima-cli_0.22.0_darwin_arm64.tar.gz"
      sha256 "0eca3beb041a2e77794614956d0eedca14b83afe36dbf7f176beb395cd30f6cb"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.22.0/cloptima-cli_0.22.0_darwin_amd64.tar.gz"
      sha256 "21e47df89e5a54b5ef36e8dfa5f8b82f4f83a9022f6a5a83709365a82f1b647c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.22.0/cloptima-cli_0.22.0_linux_arm64.tar.gz"
      sha256 "3edb5c864e31048e457601cf73f3a2b3a9f7dcf0ff4123492d52ee191ab4bb49"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.22.0/cloptima-cli_0.22.0_linux_amd64.tar.gz"
      sha256 "d3dab3116c3e942f4268b7ca29ef335cd366920ff359976448036e714a4d0bba"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
