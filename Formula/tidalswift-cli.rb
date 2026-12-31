class TidalswiftCli < Formula
  desc "Command-line tool and MCP server for Tidal"
  homepage "https://github.com/melgu/TidalSwiftCLI"
  license "GPL-3.0-only"

  # brew style allows url and sha256 in conditionals, but not in on_macos and on_linux
  if OS.mac?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.7.0/tidal-1.7.0-macos.tar.gz"
    sha256 "22ad26e4551cfdebe50d259041db215e267133689a91329f14a1adf00fa56e9c"
  elsif Hardware::CPU.intel?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.7.0/tidal-1.7.0-linux-x86_64.tar.gz"
    sha256 "b91f8fcf25948afd640b930a6da85810606fae0e0359c0d7edac846cda29d9f6"
  else
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.7.0/tidal-1.7.0-linux-aarch64.tar.gz"
    sha256 "599992abd9b4a95f5cacb1fb5778ef938748ed3fccbd07c36e1543c378981a92"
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
