# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.70"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.70"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5878069134c133cfbc603ce191a3909c95400e6530445083c2d4753dbc46849c"
    sha256 cellar: :any_skip_relocation, big_sur:       "27c3a11bcbe522265ed33ab4ee5ceaf9d31bee056d9f5422fd138c914c8215e0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "406dc4b876d0b8e88d19bf0f42b128aa8c99abedea21505e33bc1fbb99f38b70"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d29e915d66fa002f3db21d4288f8ea6021e8dff848b798f7547687bec77ea7d1"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.70/airband-0.9.70-aarch64-apple-darwin.tar.gz"
      sha256 "34dd4292be4839ee5515dd488472d3ceee84e90b53e54e6791c5fb3fa5c6ee3f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.70/airband-0.9.70-x86_64-apple-darwin.tar.gz"
      sha256 "d6b15d69984247a147ff63b794040598483348d990814b8e78862a0580362324"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.70/airband-0.9.70-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5db6bdcd5ff018cd49ed4d41c87c7cffc37c795c7b450ff42296015441da5c6f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.70/airband-0.9.70-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "065b8865cb7ac2d4e2cb5d53127ce1b968a85e8b06f4859858c8d6638c0e3b04"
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
