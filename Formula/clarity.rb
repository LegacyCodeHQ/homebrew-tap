class Clarity < Formula
  desc "CLI tool for analyzing and visualizing dependency graphs"
  homepage "https://github.com/LegacyCodeHQ/clarity-cli"
  version "0.36.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.0/clarity_0.36.0_darwin_arm64.tar.gz"
      sha256 "a74f83c730a542f7d52710749cb79abe5ea5c13f56b6d97f40f53b4e9a12fe8f"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.0/clarity_0.36.0_darwin_amd64.tar.gz"
      sha256 "965c573a076996bbe642d005e0dda4821b3b49472740c52212ece162af4e338e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.0/clarity_0.36.0_linux_arm64.tar.gz"
      sha256 "eee13ffbbcf332d9effb731857ae52222e15a93487551450b072976881094fdb"
    else
      url "https://github.com/LegacyCodeHQ/clarity-cli/releases/download/v0.36.0/clarity_0.36.0_linux_amd64.tar.gz"
      sha256 "8a7580374b1f21acf9e6c9b6933726349dcaa08b50f894525e0e40966001b16c"
    end
  end

  def install
    bin.install "clarity"
  end

  test do
    system "#{bin}/clarity", "--version"
  end
end
