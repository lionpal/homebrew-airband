# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.39"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.39"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "dac979988e83bd739e0e7e8b728da8ad5d7fc0bc1f49c33367c3046004538ab5"
    sha256 cellar: :any_skip_relocation, big_sur:       "7e6f71552eb24100f95ea33cbd15f06f651ed62bfaa4d8260dcdaeaf028c1989"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "41b54898af2af31117cfea4fafedcb988726b0f1471245c641faa945b611435f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7d5f2623efe3e59baf379b7b6ed65699774eb3d30e55b4db5e9cd490906be607"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.39/airband-0.9.39-aarch64-apple-darwin.tar.gz"
      sha256 "81eb33de69516469248524f147fa0f09197a39607cf05b80c15394ff5ff2bd57"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.39/airband-0.9.39-x86_64-apple-darwin.tar.gz"
      sha256 "e0c72fce6183bf1a23b20579d8ef0a11240c48a9fb3038781bdb35e9cfcd9333"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.39/airband-0.9.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db5d5032100f5e5061f4693c2ae3a8dfddf52b8ba7771f43c45d5e8af93227c2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.39/airband-0.9.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58fe76856843d237066bfcd60d8de20b733d75105d1175b2c53581d712d7f652"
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
