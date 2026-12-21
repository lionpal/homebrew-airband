# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.119"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.119"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "61c7b2841621e405efeda09b89d20917cd2cd874f55823765c43b2158433690a"
    sha256 cellar: :any_skip_relocation, big_sur:       "8bbb42dc9343f9bf6620329a3c8cb22ed4154c412026e8f5d0fe6fac1a05e2fe"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "fda6a6940c7a615990a2ae537f6c7a4cb13b489ed915169417877c4bc78b3b43"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "135f45fba958db676bf54930174e52160ad8d64fd514ad34d709947087188706"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.119/airband-0.9.119-aarch64-apple-darwin.tar.gz"
      sha256 "8e66aef134d5237c93f2f4660491ed842874c09ea4f91dc21562dde3f55aa3f0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.119/airband-0.9.119-x86_64-apple-darwin.tar.gz"
      sha256 "7576b11d064c8d559e4a1f340c68298b6919066fc4b4cdab100e3177e3fa7414"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.119/airband-0.9.119-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bef66d7a3253b5c247cbaea60e112fcf7c0b95d0094559beb713767f76aebfa"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.119/airband-0.9.119-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f0b396c53b044d0ef432733eb81c57aebb0ebaa049b2a8f2f527e09d2f014cd"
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
