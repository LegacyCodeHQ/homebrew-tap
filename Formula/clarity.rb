class Clarity < Formula
  desc "CLI tool for analyzing and visualizing dependency graphs"
  homepage "https://github.com/LegacyCodeHQ/clarity-cli"
  version "0.35.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.35.1/clarity_0.35.1_darwin_arm64.tar.gz"
      sha256 "fd33233c2f203b24a59b5d6fa7f45e568a4e3d65762519ddf7c557cef73db4f5"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.35.1/clarity_0.35.1_darwin_amd64.tar.gz"
      sha256 "bc78a304e3d1c3eac81d39c5dc1b364443a874a7b754747fa9f462f576e1b53a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.35.1/clarity_0.35.1_linux_arm64.tar.gz"
      sha256 "caca0558523d097662e41e37e16b070bab662aae077d82a08184987cde2c65b5"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.35.1/clarity_0.35.1_linux_amd64.tar.gz"
      sha256 "cb9f92a8a1768bbb49863b59c3078a9a58923e8947db1a9ebc43f27accc3db1e"
    end
  end

  def install
    bin.install "clarity"
  end

  test do
    system "#{bin}/clarity", "--version"
  end
end
