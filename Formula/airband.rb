# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.65"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.65"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7bc231eb76ca928c3986814714363bcbfa4f6cff0d6f08e4e9cd2ad7ff6fbc53"
    sha256 cellar: :any_skip_relocation, big_sur:       "fdab9888af12443db9b79595389417385f8629206a252b8c92142ed48e708ad5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0974249899cc55f48b5cb713eca3d1a89c6b3ee43d135734e35a4bec29985f18"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fca44acd86f98f66cc705220e1f198251c130b9348bc1a0d80f7ea2fedf33ddb"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.65/airband-0.9.65-aarch64-apple-darwin.tar.gz"
      sha256 "d86c3de390843a073a75185b8ead6edf8f4eba933418decffc20fa2dc4dad7ed"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.65/airband-0.9.65-x86_64-apple-darwin.tar.gz"
      sha256 "408167a17b50f0129f81f468d72f2308e7ae63057f07764775202367a2e4695d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.65/airband-0.9.65-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31949872e89e90a4122463da6a58ed0826d50eb480b69bf5f46f12de585e148b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.65/airband-0.9.65-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bcef4d59bb1b51f86cc90fc0fec15420425372532d23c185011db2ab59a554b"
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
