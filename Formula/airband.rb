# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.77"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.77"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "555489b63cd174b73e381d6f193d6ff406e632aaf8d982d9c6ebf6520b188bc3"
    sha256 cellar: :any_skip_relocation, big_sur:       "a7ef46462a66b11c3eb4ccf482cc818638e3d87a9b0ee7ab8f9c6c867e50f48a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bed81efd9ae1bd83b9ec590d87abea1a68e18c4beb8464a1cf6e30895603206d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e350096c67e9d20591d2c6e4739474075961131b421065601eaa928128b725c8"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.77/airband-0.9.77-aarch64-apple-darwin.tar.gz"
      sha256 "1db6869c2d119ebdbde62e6a40302b3a7b76d13f21e08afff69dab698fb07eb6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.77/airband-0.9.77-x86_64-apple-darwin.tar.gz"
      sha256 "d2e0b63b392dd48617cefce367f9ec00ed268f032e9532d9e1acad4fac0bd586"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.77/airband-0.9.77-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d9fbea0a027667e312d1a3252cd0e40b74e879fd773db94c205c600e4e6357c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.77/airband-0.9.77-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4783e11465c7fe88205f27c540c34f64805b32ed82f4e430322efc34019e6918"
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
