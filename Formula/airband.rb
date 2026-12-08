# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.40"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.40"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c85ba60ab7aa38d8f66d44506786a917111d25a22bb274b74d0690ff7b607c8d"
    sha256 cellar: :any_skip_relocation, big_sur:       "55a89beca01ade696de1e7727157fea1447d793266f1b1293d04a1750e695538"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "99d269485dbc58c0151189731d48e2ad457c1b11f318ef407e9124a46b56ad80"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e1c25a221e743ecf076edff94f170dbe3e6e1a178c648956f6816247be343519"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.40/airband-0.9.40-aarch64-apple-darwin.tar.gz"
      sha256 "9b665d1e468dcedc5b57821728d3740accd3310e2eeeb4f6f19842f8e73d7772"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.40/airband-0.9.40-x86_64-apple-darwin.tar.gz"
      sha256 "df88765b0000dc50209f9465ce655b160c7b6c610a65e9d8c226243374192663"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.40/airband-0.9.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3b39763a71a33ca68d1f80abf9a6983c80a9e46e1974bb138513f5ed24c0ae3"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.40/airband-0.9.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "352f1410e94ae44fe081b487214f2c2e6e0723895304760a2f2f693220469d68"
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
