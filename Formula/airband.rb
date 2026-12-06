# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.30"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.30"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "df24553d2f50619ac6d4b0c24444a6145d7a1849d98b5db3b18d2f6982ea0425"
    sha256 cellar: :any_skip_relocation, big_sur:       "d3f4d623db5c6e4bf4dfb1d256f2477ea9c220228e4e2f71659b411f16b97392"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0c3ba68194976775b9a20912ed288d3df6d8f1e861d0d5d6a9d9b2f70fff78f5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "638e8ded7a63814862533be292f3b95db13d9200000d3978e76f576e39fc277a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.30/airband-0.9.30-aarch64-apple-darwin.tar.gz"
      sha256 "eb1ce8f750ae33addcb35fe38cf2f46a752e7fee4421cc0ea9ed4ede341bf457"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.30/airband-0.9.30-x86_64-apple-darwin.tar.gz"
      sha256 "e40eb7b468432ae0944351f6fe9f8c0910932ceae08ebc76b41207f3bd54fbb9"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.30/airband-0.9.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0877c3c56cfd8d807536a795391249d79e9c384a264506d1634d824ec496f746"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.30/airband-0.9.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "601c3ed724d0ba3376fdfea3b1571ddf73321bba8a1b94cb9cb723c3e91c33fe"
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
