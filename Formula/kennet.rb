class Kennet < Formula
  desc "Command-line interface for Kennet, the RL infrastructure of Metaphi AI"
  homepage "https://docs.metaphi.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.64/kennet_0.1.64_darwin-arm64.tar.gz"
      sha256 "8ef21bcd99a147595771aa29d182b44d084c33573fdd73f89c5e642b29e2f3c2"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.64/kennet_0.1.64_darwin-x86_64.tar.gz"
      sha256 "087bc3aefb1bf603f8c60abd37881cb9c0efcd29e31868dd4a5a2d48efcb281a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.64/kennet_0.1.64_linux-arm64.tar.gz"
      sha256 "65263d8668c0677cf815ebf6a55fc594c7db0212212c4e7f8fda4791d29f0ff3"
    end
    on_intel do
      url "https://github.com/metaphi-labs/kennet-cli/releases/download/v0.1.64/kennet_0.1.64_linux-x86_64.tar.gz"
      sha256 "110d26e4dfef2e7f0d8a24b5d80be6e52d72196f2409da0035a5359f5ca158a6"
    end
  end

  def install
    bin.install "kennet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kennet --version")
  end
end
