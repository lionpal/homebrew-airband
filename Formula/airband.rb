# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.26"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.26"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "db27177179de29199e05f1e8234be05f47c45ab05b3b01f1baa6265d9c57a394"
    sha256 cellar: :any_skip_relocation, big_sur:       "1dab078bdf7a39ad5b93a3d7de0d5fb24325d1eb735415fbbc1cd4a29d6c4ae0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "83de20506e3de506df33113aebc8476f11785cb555a196a2940a751f9678298d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9956170ddfbc57b03bf830b3cc9f34e01d2dd1866d3f5b9cd9f733ee69fa7daa"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.26/airband-0.9.26-aarch64-apple-darwin.tar.gz"
      sha256 "abba8cd98eb2d2d6618efe006acc12b041b24c19cf5916eff0989950bebf1293"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.26/airband-0.9.26-x86_64-apple-darwin.tar.gz"
      sha256 "05e03a5e1bfa04dfb7f8959203b1513131b1428698c729754c889b104d27b016"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.26/airband-0.9.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8be53154da77b6220167042ef47bfc75be8b51b78d3efe364563400499472331"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.26/airband-0.9.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25ef3b9810ba211cf73495e89aa4da92adfd690f36debe7985e3b396e3db7d59"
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
