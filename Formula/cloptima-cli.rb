class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.21.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.21.0/cloptima-cli_0.21.0_darwin_arm64.tar.gz"
      sha256 "31d5d4b5d344cb9c127c0e0936ac84b1ab19fe26dc7a260bbfb33976a4a2f57b"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.21.0/cloptima-cli_0.21.0_darwin_amd64.tar.gz"
      sha256 "0022ed2f1c8b2eb3c1fd0d85dc8679e7607fc52f085c49d4dbed3f21d3e6fd17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.21.0/cloptima-cli_0.21.0_linux_arm64.tar.gz"
      sha256 "99d10f6a2b5e1cf1f3e0fd22f4cd988adc445cdf42bda654e2f4f291ad6ae247"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.21.0/cloptima-cli_0.21.0_linux_amd64.tar.gz"
      sha256 "f198e86f3d849739bee895ba5d1e2ed7cdc1cd3bee2f3c35fd7d1f344d7d4434"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
