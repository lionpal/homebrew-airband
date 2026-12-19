# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.111"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.111"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "14f56daa9dfbe9b597499732e38cedf416d4643b2373ffca0e0c35ec338958f1"
    sha256 cellar: :any_skip_relocation, big_sur:       "68d90661db74938f852d5ba59c314222f42088b29e4bcdf0ed64f3c422d71e62"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5bc7ff650c51e753ae0769afe46091e05c787f9592d965bae1711836db7cf9bf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c7492cf651daa80f9206b51e728b79779f80459e60d88efeab83ea6048771fe8"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.111/airband-0.9.111-aarch64-apple-darwin.tar.gz"
      sha256 "91c04a511db7c207b7cfbbe066c188497f4d754880a567b72c20e3a548d669ca"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.111/airband-0.9.111-x86_64-apple-darwin.tar.gz"
      sha256 "3cdd8b794287f2e145151885dd6050b4ad5af32d6a8374d21d763deab9873147"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.111/airband-0.9.111-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "834c3d84aa9722d0609aed2b7335e6ac46c40a72e748b0a425f80d9a7d080e5e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.111/airband-0.9.111-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd40c0eafae706fabb0c4dcae6c275a1e9414aba55895252c9cb2daf479dd7b7"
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
