# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.109"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.109"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5ef992b01b0561e1f63a5b066a0f40c00cf64f91cbd107dd8af4d09fb2482d70"
    sha256 cellar: :any_skip_relocation, big_sur:       "1223dd4fd0886196b03be8ddd20d090653ce2df6f09fdccc16d95c0d93264c15"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "63c6af09e88af0d1b8d3f5cd2eecc7b86ae147c615b484496d9460b1ef2296e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fd8ca295f182fb32d74cd7f1ab6821fb1f41df311914382f008a6c4446350d79"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.109/airband-0.9.109-aarch64-apple-darwin.tar.gz"
      sha256 "89174d1de4d3b1d94e50c84f0bd74e3c39fa3ee0fe67ac9daf970c17c7bfa2ac"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.109/airband-0.9.109-x86_64-apple-darwin.tar.gz"
      sha256 "99d4a12ecf8ad6017333513e2bbec15a9f5138d4abf6cc8d528d5faedd10387d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.109/airband-0.9.109-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecdf9ba0a92de8ceddbcddf3bc379467e983b10de908b0ec3c70ed62ba41f9b5"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.109/airband-0.9.109-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "720bcbbd6d0a068b626593e5c0a01f2522b279ca56be04b62cee039b437a08b5"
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
