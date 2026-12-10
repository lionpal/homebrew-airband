# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.72"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.72"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a7f3b7e1c1491bd6498f23918551f88107d3f1c1e16ff3d0e81b808c11cc2176"
    sha256 cellar: :any_skip_relocation, big_sur:       "382985cbd8ef43510c9e309eb10bf97345557257670692a3aba831cf5ceb4b73"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e3baa0148e8abc69502f98a8ebf4445a0fd420fd06eab7ddcdab594aef68dca9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "62ccc7d4f71b18d3082c6a737c01714a793ecb84fe4473701501690626c386fb"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.72/airband-0.9.72-aarch64-apple-darwin.tar.gz"
      sha256 "12c001201f144c02d0ee0fffe70c32748e34e1a93c201307bb537c29f881379c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.72/airband-0.9.72-x86_64-apple-darwin.tar.gz"
      sha256 "575419409d79724bfe8dc322abf1e09c1119e46a8f807cb42972fba3b561baef"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.72/airband-0.9.72-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "645ab5b8bb1f51614009bb039e0f9df02416e6e20e4e0d02385fd933cc8621fe"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.72/airband-0.9.72-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "570a0100c4f2f0baa706dc885b4154a1413345e8efa86ac6ded211a8c4fcd2eb"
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
