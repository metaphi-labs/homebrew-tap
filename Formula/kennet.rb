class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.71/kennet_0.1.71_darwin-arm64.tar.gz"
      sha256 "928a64479897109f096421a977e80692c0e9044a74680bb6263849ac6da70631"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.71/kennet_0.1.71_darwin-x86_64.tar.gz"
      sha256 "87db0918b476793d252e3a965c082ebeb46f9f387591f5ae5f2eb3bf3a02587b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.71/kennet_0.1.71_linux-arm64.tar.gz"
      sha256 "1a2dbcfbf2e5a4d8381642a911c488f0bdf21105c46c93e84197f052af2d2a9b"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.71/kennet_0.1.71_linux-x86_64.tar.gz"
      sha256 "881c7294856a666d2d54787cd28e33643e3f2b13bd768e126a3073878d7cb9d0"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
