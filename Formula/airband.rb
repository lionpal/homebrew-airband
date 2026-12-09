# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.61"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.61"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a267b66a31f1b90976a697bba6f1497f3d4062033c8d5edb54961ba32866b99f"
    sha256 cellar: :any_skip_relocation, big_sur:       "8715ddd98341ee6ede23404ba797494a72c04015c1c775b116b2cfc1972eaf00"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bd2d9bbce6dca2191b06128acc6252406341db4735a9e4892a1e7f336a5de698"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ea26153be164ce4bee25b7b0d03187afe58f4932443c5dbba12dfd5f1595c253"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.61/airband-0.9.61-aarch64-apple-darwin.tar.gz"
      sha256 "1c8b051d4365e132c9349350e930746de07317e9b6c923797fc423e91985ec26"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.61/airband-0.9.61-x86_64-apple-darwin.tar.gz"
      sha256 "e2c73de0327de4ec6a4755f601bec95d44cf4804cb6fbadffa74def4a79a1a5c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.61/airband-0.9.61-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a8d7792fc824248630bde56eea941f0da22c5b38b0aafd7d94696a9be77f48c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.61/airband-0.9.61-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba3e84ddfadd74e95242a1ceb9735f396cee95fe93c7608f58c13ff7a424428b"
    end
  end

  def install
    bin.install "airband"
  end

  # No service block on purpose. `airband install` writes its own login item (dev.airband.tower), and a
  # second one from `brew services` would start a second tower on the same port.
  def caveats
    <<~EOS
      To set airband up, run once:
        airband install
      It adds hooks to Claude Code and starts the tower at login (macOS).
      Do not use `brew services` for airband: `airband install` is what starts it.

      After `brew upgrade airband`, run `airband install` again to restart the tower.
      Before `brew uninstall airband`, run `airband uninstall`.
    EOS
  end

  test do
    assert_equal "airband #{version}", shell_output("#{bin}/airband --version").strip
  end
end
