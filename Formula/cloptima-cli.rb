class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.23.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.23.0/cloptima-cli_0.23.0_darwin_arm64.tar.gz"
      sha256 "2cf86e65590c385f6d4c5dc0c632b0b63c79d774e1ffe57651765ef5c54d53c8"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.23.0/cloptima-cli_0.23.0_darwin_amd64.tar.gz"
      sha256 "1d8deaa964feab9444b09616cd44b728fd291f17a2008dde1e9bd121f2c82400"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.23.0/cloptima-cli_0.23.0_linux_arm64.tar.gz"
      sha256 "44236b4720c5e057a76cac14ca7916df236226f56e6234a78038fe70721985e4"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.23.0/cloptima-cli_0.23.0_linux_amd64.tar.gz"
      sha256 "9302a12d1e12f161cf6a13decaf373177260a78bd70dd55b89fc8817db6698f4"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
