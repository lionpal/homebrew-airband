# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.101"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.101"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0deb25c509413d88d0ded55f27ec45500334a7dbe1d395014a2d91fcd77ca4d0"
    sha256 cellar: :any_skip_relocation, big_sur:       "a5d7725ad032717b7f2099591aa4d9408dad64802a2741f14707bc0a93795ef3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0b4a92e2c95298a183d5f51476c3ddaab883fe16e9ba4c4588418ee76dfa8588"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "894722534e62887b0208cc83612415159282e9921de528df9a6634cf4fdc31b9"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.101/airband-0.9.101-aarch64-apple-darwin.tar.gz"
      sha256 "35fd86160d891718fa2d5812282c98cc628fbf482930c80b7ee2fc6b0b873be0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.101/airband-0.9.101-x86_64-apple-darwin.tar.gz"
      sha256 "5f89dca7f8675d30414bad89b58ef2f64db8d148e08f87486731b66fcc38ffb4"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.101/airband-0.9.101-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7568300b1667198ba04bf0d539a6ba19bcc5822c1b63a73f16d695b9c02931cf"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.101/airband-0.9.101-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c819488092b36e08586b5fbb33e97268499b537cce0e880f123a65905461fe72"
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
