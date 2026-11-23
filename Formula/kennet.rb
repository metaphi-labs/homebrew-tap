class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.63/kennet_0.1.63_darwin-arm64.tar.gz"
      sha256 "61561fc3405d9a2f6eef07e6d1bf42fbc1acc04a516dc4db633bb851615fb680"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.63/kennet_0.1.63_darwin-x86_64.tar.gz"
      sha256 "465ba0e3c4697311d5ca919d87c3772ff1e3c964a71414fcaa0f79194f367f8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.63/kennet_0.1.63_linux-arm64.tar.gz"
      sha256 "85115bfbe82e34011a4b6c8f1ec45e02509152c6e7412402ce59087b03af3cbb"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.63/kennet_0.1.63_linux-x86_64.tar.gz"
      sha256 "4624c3f7fc33c6674f42a26d22d56644ea3dd660a69d04f8bd1ad1c13c1c9659"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
