# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.63"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.63"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d91f6912daeca7dccc0eea2783006c201f8e5e724cdc1c123e0a70bc7ecccfed"
    sha256 cellar: :any_skip_relocation, big_sur:       "7ef2ca3f4a51f526fb443db0ed227c9dfc5af742e2c378d0fd2189aa71c7143a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9891756a5423fb7a710cf3cfbfb3ff85fecd22293da18cf2831783cc451121af"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "399eefae304d66cc943ac0007086380e9c3eb86e908bb790d0d7fb721b88017d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.63/airband-0.9.63-aarch64-apple-darwin.tar.gz"
      sha256 "88d1a9d51fd2bb2431ce80fb6619316620d267d45f112da7e24a6b36dac9f3af"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.63/airband-0.9.63-x86_64-apple-darwin.tar.gz"
      sha256 "b21cca532295011cbf65e39d3a679939320f6564f770737b0a54268614b32692"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.63/airband-0.9.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f12d68ed7f002fdd3e1fa7bd21a475cd48673a2e4d098a9ddd1af8855e2bfe6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.63/airband-0.9.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb01af9fa58275f073f8227f74538386e5a23ad0eae80df2e18f43a22ce74c7e"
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
