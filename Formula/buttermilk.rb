class Buttermilk < Formula
  desc "Language checker, formatter, and language server"
  homepage "https://github.com/LegacyCodeHQ/buttermilk-lang"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/buttermilk-lang/releases/download/buttermilk/v0.0.1/buttermilk-0.0.1-darwin-arm64.tar.gz"
      sha256 "4e14ae5b1460f9220f10f3436343510e98818f132b1a2d4383747f743be45633"
    else
      url "https://github.com/LegacyCodeHQ/buttermilk-lang/releases/download/buttermilk/v0.0.1/buttermilk-0.0.1-darwin-x64.tar.gz"
      sha256 "e7bab9785e20ff792cddd11859f4a64a0f7cbec8189547d76040a2b2e16f38f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LegacyCodeHQ/buttermilk-lang/releases/download/buttermilk/v0.0.1/buttermilk-0.0.1-linux-arm64.tar.gz"
      sha256 "39871ef1cf96dfd533d5d9a0c360d73e9b60c952f6aa7987379fb63ae811e6c8"
    else
      url "https://github.com/LegacyCodeHQ/buttermilk-lang/releases/download/buttermilk/v0.0.1/buttermilk-0.0.1-linux-x64.tar.gz"
      sha256 "0c89e443105a36ea72f13767183f8c36e5c96bae9fb7ac7ca688a9d31dd308bf"
    end
  end

  resource "project-license" do
    url "https://raw.githubusercontent.com/LegacyCodeHQ/buttermilk-lang/9b0e53a872133b76e4ca62927f89cdf221e97fc1/LICENSE"
    sha256 "b40930bbcf80744c86c46a12bc9da056641d722716c378f5659b9e555ef833e1"
  end

  def install
    libexec.install "buttermilk", "std"
    bin.install_symlink libexec/"buttermilk"
    doc.install "README.md"
    pkgshare.install "LEAN-LICENSE", "LEAN-THIRD-PARTY-LICENSES"
    resource("project-license").stage { pkgshare.install "LICENSE" }
  end

  test do
    (testpath/"smoke.bm").write <<~BUTTERMILK
      import std.lists { Count }

      platform Console {
        fn print(value: any): unit
      }

      platform Process {
        out type ExitCode: int
      }

      type Item: string
      type Items: list<Item>
      op Items: count

      entry fn main(): ExitCode needs { Console } {
        let items: Items = ["preview"]
        let count: Count = items.count
        Console.print(count)
        return 0
      }

      test smoke {
        main()
      }
    BUTTERMILK

    ENV.delete "BUTTERMILK_STD"
    system bin/"buttermilk", "check", "smoke.bm"
  end
end
