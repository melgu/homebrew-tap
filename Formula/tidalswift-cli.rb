class TidalswiftCli < Formula
  desc "Command-line tool and MCP server for Tidal"
  homepage "https://github.com/melgu/TidalSwiftCLI"
  license "GPL-3.0-only"

  # brew style allows url and sha256 in conditionals, but not in on_macos and on_linux
  if OS.mac?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.4.0/tidal-1.4.0-macos.tar.gz"
    sha256 "3f4105ad92705ac95e967a344c2c7cb1c7401cec77c05b463d0ac266bac1ff1d"
  elsif Hardware::CPU.intel?
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.4.0/tidal-1.4.0-linux-x86_64.tar.gz"
    sha256 "38b1bb50d559d1033a5fef07884805579659a8a90ef6a585556927490141d434"
  else
    url "https://github.com/melgu/TidalSwiftCLI/releases/download/1.4.0/tidal-1.4.0-linux-aarch64.tar.gz"
    sha256 "ec744dad8796b0bad2af586148e5b18ad671c7380c7ec267ecfb0760a7ee818c"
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
