# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.133"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.133"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b0b0372d68e6f90ac078ae6036691a4c7fcbc8aedad6890c3f8bc169e09beef9"
    sha256 cellar: :any_skip_relocation, big_sur:       "58516ff72bee506c0b624fd8005a563a61fd9db85f372e1c4ae6f8d9b7bc46a5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8b4821f19e450b271a50e19cb15528b892624e5ebfc5e2ace75ac0d2f466cd36"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5f8d8aa735e998dfd81e37d1da1bc9a6b049690193e0592543b5ca4df55f5e30"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.133/airband-0.9.133-aarch64-apple-darwin.tar.gz"
      sha256 "3a438e7c63ddcc1d2a353944fe8dc12467598e3983447705fb55fe434e068fa6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.133/airband-0.9.133-x86_64-apple-darwin.tar.gz"
      sha256 "f2c9021ad5cd78b2f51dc33604aa7210549601ee7535a8f046319a0753af9232"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.133/airband-0.9.133-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "210b2410b2998b91d01a90871602052ef83a9a290325a00dd547d6bd3cf91174"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.133/airband-0.9.133-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bea18de25ecf53cb7a810afec4b158c5caa99085741cf9d9caf98cbc1063af9a"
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
