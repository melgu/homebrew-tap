class TidalswiftCli < Formula
  desc "Command-line tool and MCP server for Tidal"
  homepage "https://github.com/melgu/TidalSwiftCLI"
  license "GPL-3.0-only"

  # brew style allows url and sha256 in conditionals, but not in on_macos and on_linux
  if OS.mac?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.6.0/tidal-1.6.0-macos.tar.gz"
    sha256 "4b51091338d363bedb3856207737836d8e1d5c8af911e1c43509ab74c7fa1b24"
  elsif Hardware::CPU.intel?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.6.0/tidal-1.6.0-linux-x86_64.tar.gz"
    sha256 "f021c82a491eeda4e14816233e4340d63e7a254916bccdc77e290b5e7a56f87c"
  else
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.6.0/tidal-1.6.0-linux-aarch64.tar.gz"
    sha256 "6d24df183bf1680eb71f63da66b6f1c728b56a5901380d90b7ba6aa58c10a6f9"
  end

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    bin.install "tidal"
    generate_completions_from_executable(bin/"tidal", "--generate-completion-script")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tidal --version").strip
  end
end
