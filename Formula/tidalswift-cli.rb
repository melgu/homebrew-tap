class TidalswiftCli < Formula
  desc "Command-line tool and MCP server for Tidal"
  homepage "https://github.com/melgu/TidalSwiftCLI"
  license "GPL-3.0-only"

  # brew style allows url and sha256 in conditionals, but not in on_macos and on_linux
  if OS.mac?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.5.0/tidal-1.5.0-macos.tar.gz"
    sha256 "fbbc7fc8706547fc5f121df17da2dc3f4a6da252b6d0cb5109c31541c474d75a"
  elsif Hardware::CPU.intel?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.5.0/tidal-1.5.0-linux-x86_64.tar.gz"
    sha256 "0839fd6a15f3a09dd36803c53193cf64339712fa0b2e43d2143d9d5a873f5f94"
  else
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.5.0/tidal-1.5.0-linux-aarch64.tar.gz"
    sha256 "40d9280fa816ef63868f286d6afb28e336cbf091dda40a1d50097ce1d3d75479"
  end

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    bin.install "tidal"
    generate_completions_from_executable(bin/"tidal", "--generate-completion-script")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tidal --version").strip
  end
end
