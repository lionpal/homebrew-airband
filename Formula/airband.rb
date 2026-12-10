# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.67"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.67"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "19b90c8ef423fa5361cb5be80d2a5cd0bc4e7c44965cdf62b6a3a22c35135671"
    sha256 cellar: :any_skip_relocation, big_sur:       "b94d42689b982ff974e726e2288fbff0cc2f6b223c7715bac78b5693a3d06793"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0604159f184c27720e9eff719018708c96a892d4df8bdbe4fa78f14335a9ea74"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e8a421cc1ad438a13054de88f59b3022b272b283d581b8bb6735154f14e3d7a7"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.67/airband-0.9.67-aarch64-apple-darwin.tar.gz"
      sha256 "07e2af140ecc4d1548478bc4b27566beba3b26f6db79d8828539eeb4fd584bb1"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.67/airband-0.9.67-x86_64-apple-darwin.tar.gz"
      sha256 "2d28feca00a0d3e8bf63e16a6addb99244dc2346c2ea4bd69dc7a3e52eb53470"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.67/airband-0.9.67-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d07552dee7a8328127d2089700ccc156cc690624c471179daa5a5f422ab27dd8"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.67/airband-0.9.67-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f2e774a6ee2332e6c87685a55683a223edc45aeba723c2c5461933eb0f3796e"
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
