# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.58"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.58"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b16929f29e9452fd02166b28217928b95842766711c0b147a4a295061a9539d2"
    sha256 cellar: :any_skip_relocation, big_sur:       "997cbc905cf45ab0ad6e9a604bb26a6ad4c2b4e00a85775b817107b379f494a5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dced2aea8f9d1936ea210e82c7f5cef07d20237b8ed6fb7dcfa2d24ff7f62b4c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "84e9f301cf372635931337abec741a86d0d6835a5bf1d687cfc7ce62112d8f53"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.58/airband-0.9.58-aarch64-apple-darwin.tar.gz"
      sha256 "a868ce1f0f14f7cb8018dbfb99c0b23ecca9f841e6acca990d4d509caa35f6c6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.58/airband-0.9.58-x86_64-apple-darwin.tar.gz"
      sha256 "0dc9b1178857f7c326a4945d3b5d188e281e51e85c44c635e066f78173a6515e"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.58/airband-0.9.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "680134c0368d6ba4b00d93c45b489d3a0d4578b4995f2fe4ac147fcaade91268"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.58/airband-0.9.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23e518dd9665bfd6c729e68661e1b12f0f03be3606b197f30b843ee15e40e491"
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
