class Clarity < Formula
  desc "CLI tool for analyzing and visualizing dependency graphs"
  homepage "https://github.com/LegacyCodeHQ/clarity-cli"
  version "0.36.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.1/clarity_0.36.1_darwin_arm64.tar.gz"
      sha256 "83f3f1a9adfba36f07e8f90e266bcdccb4993beb9bbcf2337723bd5669de183f"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.1/clarity_0.36.1_darwin_amd64.tar.gz"
      sha256 "d1bfc624db95f082c8ff017e26423ac558805243b5b8c90e1fc235f62f28f550"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.1/clarity_0.36.1_linux_arm64.tar.gz"
      sha256 "110785a3821d62cfe9053fbb1182d3d0ed81d54a624195813cdc41dabe899f60"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.1/clarity_0.36.1_linux_amd64.tar.gz"
      sha256 "9655334f6a2ee8622935b817bef5711484eca6f9a56afc19fe735a1d48ef04de"
    end
  end

  def install
    bin.install "clarity"
  end

  test do
    system "#{bin}/clarity", "--version"
  end
end
