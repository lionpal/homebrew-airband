# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.28"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.28"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4a448af2489146ca05ddafe186e61d1b394d24f8acf123800eea8927e52968ac"
    sha256 cellar: :any_skip_relocation, big_sur:       "68ac0cc05b8c8df986ef48902f04bfeb311d0ddc3a6e2be83e152cdc2a49d459"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8f3f6ad7929b550ff4649638551e1bb5800ead76a5c8a6cd5cb628f7ffa502b0"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c1d544bce9296c173d2167798c32377ff6e3085d63ba961c8b716a9d1019f6ed"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.28/airband-0.9.28-aarch64-apple-darwin.tar.gz"
      sha256 "4c15b53f0a88e1f0a463eb76efb33452a3a1dc4b45210a217d8a18d809829eed"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.28/airband-0.9.28-x86_64-apple-darwin.tar.gz"
      sha256 "ac79f792943917f4d49ba8dd307e58fb294aef00bc3cdd9c020555acdbe16324"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.28/airband-0.9.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "906992bb291233e0db0dac5b7927578900716f41bd13e7e9bcbb863bbf4256a7"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.28/airband-0.9.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe185ed2f36b868e1bf7585611790c01d9576621c9202e49bb24eeb1e8138deb"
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
