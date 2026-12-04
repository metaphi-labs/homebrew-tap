class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.75/kennet_0.1.75_darwin-arm64.tar.gz"
      sha256 "b49c4ddce950226e0fd47768fc3b40f60d66b8be7b89663dc81127019c4a7573"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.75/kennet_0.1.75_darwin-x86_64.tar.gz"
      sha256 "1fe244d75fdb9e563a44557022c4b39cbbf2f3939af527b2f0bc86b1e2acba00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.75/kennet_0.1.75_linux-arm64.tar.gz"
      sha256 "b255412ad666ce373caba3f7092dacf2971ad719edea993f874c01ca086f21f2"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.75/kennet_0.1.75_linux-x86_64.tar.gz"
      sha256 "747399be75dc143c97d831a55fcc09a15008441cf4e2cc09eb221539ce4e7e39"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
