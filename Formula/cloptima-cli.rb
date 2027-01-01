class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.25.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.25.0/cloptima-cli_0.25.0_darwin_arm64.tar.gz"
      sha256 "6c7a7b6df6aa04030b3bc728b090863efe9a1505cfab417c46ea4378baf85320"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.25.0/cloptima-cli_0.25.0_darwin_amd64.tar.gz"
      sha256 "f38969100f270c984a3a7f3ab1227f686aa65115cbd9a410b7e1a203eaf3ad77"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.25.0/cloptima-cli_0.25.0_linux_arm64.tar.gz"
      sha256 "1fab71573f9c3ac4ddbdc940c55d7b5ec7b53d36ccfa6f045880ae695fb562a8"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.25.0/cloptima-cli_0.25.0_linux_amd64.tar.gz"
      sha256 "8620623dc3d344ffd442aded6d148281282def93e69c5e52fab7bf72837fb934"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
