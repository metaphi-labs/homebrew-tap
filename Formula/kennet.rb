class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.76/kennet_0.1.76_darwin-arm64.tar.gz"
      sha256 "ade296392f854d6505bbcac82e3283905a400536c0d60f7165095d3a2dc3c102"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.76/kennet_0.1.76_darwin-x86_64.tar.gz"
      sha256 "b4b0dc9d052e1c024243348518ef67683461b052a6813ebec85d34826fcf1505"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.76/kennet_0.1.76_linux-arm64.tar.gz"
      sha256 "009eb5f638735a2c2d55a10dd84f49af5368bfd12aea2ff6425651f1bc4bbe24"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.76/kennet_0.1.76_linux-x86_64.tar.gz"
      sha256 "df6bec39590879a3b2ab20779d69dd214ab2c63c45ab49743d1c4fe7f0925de4"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
