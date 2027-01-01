class CloptimaCli < Formula
  desc "Cloptima command line interface"
  homepage "https://cloptima.ai"
  version "0.24.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.24.0/cloptima-cli_0.24.0_darwin_arm64.tar.gz"
      sha256 "13083efc9cdadcdaefdb36b97a22d238860c94eb44fde01818ca07d4b3ad7ae2"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.24.0/cloptima-cli_0.24.0_darwin_amd64.tar.gz"
      sha256 "eb9f36b8074fa4b7a26375f75d80b3fc848f4abef829161d58b6f6fdcac63f51"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.24.0/cloptima-cli_0.24.0_linux_arm64.tar.gz"
      sha256 "058113434a3545016fdf6ade50711f4f698e677e653d5e84cc33df895d309969"
    else
      url "https://github.com/cloptima/cloptima-binaries/releases/download/cloptima-cli-v0.24.0/cloptima-cli_0.24.0_linux_amd64.tar.gz"
      sha256 "76df3d9a7c4295e5c030dc5980513c394e6028fca8292e4b02638c91be6d2f11"
    end
  end

  def install
    bin.install "cloptima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cloptima version")
  end
end
