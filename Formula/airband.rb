# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.137"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.137"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "082f905e2639bc5ce642fdb30c7e02abc6e3820bb2ce189d34fcf3b1e891539d"
    sha256 cellar: :any_skip_relocation, big_sur:       "1d6d0e98a67318376fccf2a44a6cf314075da3d8e856e5f12bb58c5e82e7cfdb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "26613afaf6d0771e7027ab21725d5f5659f3ef1beecc70ada7c79b55e0feb9b3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e4d95e8ce92893a31a0f2d1c6646cadefe0d9b5ba9a61403ce2af5d0f44f0e19"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.137/airband-0.9.137-aarch64-apple-darwin.tar.gz"
      sha256 "10a2a8dbb6cb464ba6e73a70cc742f05b8bcf5df544ceae64cbadf379e779dce"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.137/airband-0.9.137-x86_64-apple-darwin.tar.gz"
      sha256 "fc16847e820638d748e7001393fa17c3dad8c8722b2df4a668736392c2ded8e3"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.137/airband-0.9.137-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a374e7d83a330d3086bb7f423f8c7cb6dbe48df4963e0aef84604bbe39ac4ea6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.137/airband-0.9.137-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cdef21accd68c270e1cfa425863cb1e6675185436d173a0b060877c3bf1b7db2"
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
