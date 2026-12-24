class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.20.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.20.0/cloptima-cli_0.20.0_darwin_arm64.tar.gz"
      sha256 "b8c2b74a7898b62361859e5bfc4dc089fe7aec5ef5e837dff514e767bf2a3e6e"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.20.0/cloptima-cli_0.20.0_darwin_amd64.tar.gz"
      sha256 "38cc74d0577b1bc28d67b9a62a00db3ea870bfbb4be9946e5e49b26b6b114fb7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.20.0/cloptima-cli_0.20.0_linux_arm64.tar.gz"
      sha256 "d3f0d405623a13d9f561d0d2c1b4ad6f3e59a57833c40d6784747b742bb11450"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.20.0/cloptima-cli_0.20.0_linux_amd64.tar.gz"
      sha256 "ffed27aa1e6f0dbb61a071f19b8e5d217b169691d2d724d068376ab62b623bb5"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
