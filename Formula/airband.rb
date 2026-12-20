# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.113"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.113"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e577860ff14a81ce5ebb22066387c87e34cc0ca3894a9b96b1f180e4bb1dcaf1"
    sha256 cellar: :any_skip_relocation, big_sur:       "d467944b54062ad531226ae04f710e5be22087e3db9f1f6a8f2c27532ba3936b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dfc0353d2115ba5472beedee380f68f2968b142d847191d68b81cee1e7f580bd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5fe24d6862406698fd39eeed49ca8db2e3c24c70667afe7c80bf8f3f2f40598a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.113/airband-0.9.113-aarch64-apple-darwin.tar.gz"
      sha256 "ead28cfae3fb38d0bab5ec61cb07108b619d42c5a6e47412952702dc1a1d3282"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.113/airband-0.9.113-x86_64-apple-darwin.tar.gz"
      sha256 "c00215bee011fb55cf93175f06f4f3258dae87ecebfd1d01e61730b7e7b923a0"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.113/airband-0.9.113-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87d4d02172b375f42b2cdc8e4300822aded7ad8b04eb3571a561869c81b44039"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.113/airband-0.9.113-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f780ae11457e035d5448246b9d08342bbaed1fd84f3e90b4e5f0eb57b5638f3d"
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
