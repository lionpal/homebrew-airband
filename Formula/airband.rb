# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.49"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.49"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "209bf43397f87e2b2590da64b2938bb6749b4a24c1e2927157e57cf979602a31"
    sha256 cellar: :any_skip_relocation, big_sur:       "f022c86d6f2bee7293e185ff808ceb027ea7e3871f2e4b077e0eefd77393c02d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "46d53461dc77f39224cb5cc8c4c9f4aefd5718120f9e5e43ef3564a4093786d4"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fff0cb2e660e62c3b3e50b6c551d67a48c6ac4a96f2c92cd4d016b127dda160f"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.49/airband-0.9.49-aarch64-apple-darwin.tar.gz"
      sha256 "41536bf8f0650777c88e7397e9d46d87b03c4470bca513359131a3900ba3d3ec"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.49/airband-0.9.49-x86_64-apple-darwin.tar.gz"
      sha256 "79c2176d642de7cc4a533c27ce286a5c4ba2cae4ccba21a7539e7a1dc9cdbc09"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.49/airband-0.9.49-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88ef4bac12a4e2f74f118f61f9fea2ac98c22f99520e00601e6b8a35ea7b9038"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.49/airband-0.9.49-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "754e6218bf094e75f661ac3335420071cd836d223eaad8bf8cc16ffdf3cd45b3"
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
