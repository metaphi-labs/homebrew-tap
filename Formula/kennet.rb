class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.77/kennet_0.1.77_darwin-arm64.tar.gz"
      sha256 "4ebb14cc45e26908ea5c15a9438c35d917240621d438e0bfbdb520768ae0e428"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.77/kennet_0.1.77_darwin-x86_64.tar.gz"
      sha256 "4f6a0de5e22004e90f0cb899bcf100a065cc689c4235e6e983bdc5f56c599d0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.77/kennet_0.1.77_linux-arm64.tar.gz"
      sha256 "89c8d5a917adc1163d5bd1cbcdba8e5aabbf1bb15b9a122a89005daccef4d370"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.77/kennet_0.1.77_linux-x86_64.tar.gz"
      sha256 "75d1629cc5d777382dbdb2bddb84afc5e614dfea957d60d00919f4152219e7cd"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
