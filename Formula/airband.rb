# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.84"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.84"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "08022d0aa16ac433fa46bbc6511bba9b46efeb0dd9fb2c4d553d7fe999d86d20"
    sha256 cellar: :any_skip_relocation, big_sur:       "6bf377bcd781963bcb027e1ee0b6bf0c56627840d97d6d7e8d2fed817645368d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9d1fa67f1af58ca4b6eac7ac46cf09705bcf6f5bfb15633051ef5b6cce8cce0e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3742cd2d267f60a43937dfeae9cbf4490af69708cc1ead90145b40bed0b9219d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.84/airband-0.9.84-aarch64-apple-darwin.tar.gz"
      sha256 "e1b063385b2093df0553559c4dbbd2fd6e7c6eebd5479fab8fcf776b42064b3b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.84/airband-0.9.84-x86_64-apple-darwin.tar.gz"
      sha256 "05db8edf6428b52d0cbe9a646643bea0c0469ff28dbea40ed5acd36b1bd443ad"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.84/airband-0.9.84-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc10f9082c4c89b706b1aab2ba49b937b6f7525c87e74b349bdb6e179f69c7b9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.84/airband-0.9.84-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2d72671bab8e93880b720f2d63cbf5340be713860b9f1f19558cf1fc24aaeec"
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
