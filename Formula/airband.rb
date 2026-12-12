# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.89"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.89"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d87a053c895fcbdb4ecc6e01bb8f4a60aa2a7cc00fca4d2c338f1dd19c238cba"
    sha256 cellar: :any_skip_relocation, big_sur:       "fc913597a324ff8b29516d77119fbd1fddc176ccf8b7933e57335327e1f124b1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dfa18819687602c1cc25608539c05548338cea34f3fef9b92d56e83d564da8c5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4e5e4c88a738bf35a59e8c8f40deef8b09864e13c5a74ea84dfab194f8021d96"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.89/airband-0.9.89-aarch64-apple-darwin.tar.gz"
      sha256 "fccf3b44d87bdec9a70e4fa81e0b7ab040efb43d390a20b3944420ce305a4f06"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.89/airband-0.9.89-x86_64-apple-darwin.tar.gz"
      sha256 "892ab414f0426d06412ba3ad8fd104a1c97001f126a870dc320704b9c3022094"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.89/airband-0.9.89-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfb9d60aa430a65a0c3d38796b2bdc239cdf78709ec3e223d67a4e0f8180944b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.89/airband-0.9.89-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ddfe7c61933e5b2ff6ce119703a602db480c010a713e3753ff7911c8058fdc9"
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
