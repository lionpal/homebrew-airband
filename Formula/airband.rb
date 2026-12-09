# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.62"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.62"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "849749e2b00db0c6cb1067c7fa29dd40b96d3fda9f23f90c4ba1366a726ea11e"
    sha256 cellar: :any_skip_relocation, big_sur:       "4070f0c0781652e4690067db6d35747e6da3f4bd6149b43966a15e79e5d8328c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "95d99c66fbb568d8bb90ad8309925ad19005b94254b270f1557b1f3a1e2dc783"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f6ff0d446c01c38f8c5fa23c80d366e74311620de7bae9b95f465980497b2249"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.62/airband-0.9.62-aarch64-apple-darwin.tar.gz"
      sha256 "616c772c22cc76c4b05580d340a9dca480eac54f7d7d31805aee74f8ca623045"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.62/airband-0.9.62-x86_64-apple-darwin.tar.gz"
      sha256 "7bf1c2a272060ca5eea1ab90d8bca8ea5cf0d40f635450a7f9938adeeb046e92"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.62/airband-0.9.62-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10a8f55c07f1355fc2c639fcacec81c4e06a1deaf49433d3d8ce940b73d20cd0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.62/airband-0.9.62-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17e4c1b38007491d7f2f6fc278e65a912a12d1a16e157ca300dc8227b325b496"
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
