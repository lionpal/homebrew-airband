# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.147"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.147"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fe40001af5f6a360f9477314b3eb243b79d7b95617e1de453faa9c6c571cfb0e"
    sha256 cellar: :any_skip_relocation, big_sur:       "bc711acb10ab218136d70a8907e28dd6fedec57b49ddd43c35f97740a0fea1d0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "521fcb82c514a94b3728f664720d439ede2d11b017db6a8bcd4497289c01051a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "147d16354ad7a1b44f3975dca97338f8c2b595239afc790a2bcc1c9e613100f2"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.147/airband-0.9.147-aarch64-apple-darwin.tar.gz"
      sha256 "862d25f3f42f60a85aa20969a018b73a87141e146978a7e8c98db539ff8998c0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.147/airband-0.9.147-x86_64-apple-darwin.tar.gz"
      sha256 "d5fd4ced11f4d013e753a2074bc85b4c8dbdd8c05bab8fc7e927ed47482e712f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.147/airband-0.9.147-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b22484a0698655de15adcd935aa171c1088322917ef00df03bb8a37df1e11403"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.147/airband-0.9.147-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6854571a97df4b6db354952f9512b346b51272c2066c25d19b11829066739eea"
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
