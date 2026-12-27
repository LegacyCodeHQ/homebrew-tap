class Clarity < Formula
  desc "CLI tool for analyzing and visualizing dependency graphs"
  homepage "https://github.com/LegacyCodeHQ/clarity-cli"
  version "0.37.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.37.0/clarity_0.37.0_darwin_arm64.tar.gz"
      sha256 "471c8c5d02c979b8b0af75a5f51d89e02b5383e8c3db943e2e7de0aa2d11ab49"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.37.0/clarity_0.37.0_darwin_amd64.tar.gz"
      sha256 "b1354681345c2a8a37b84b0561ebf787d0b56c412bd220d2c85125cb38490596"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.37.0/clarity_0.37.0_linux_arm64.tar.gz"
      sha256 "6338eff6a69394663d15b12e11ae8003db8aadb165e34c94712fdd90cb89b40f"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.37.0/clarity_0.37.0_linux_amd64.tar.gz"
      sha256 "02b8098c4a6c7d8932f75cba0604f0507c3e050f641c5f42a25d7b5030befac6"
    end
  end

  def install
    bin.install "clarity"
  end

  test do
    system "#{bin}/clarity", "--version"
  end
end
