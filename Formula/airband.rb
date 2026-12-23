# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.129"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.129"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8b7ac8bca0461118c2ef19042f249e4d321032cd42a4bdbdac54092044766eda"
    sha256 cellar: :any_skip_relocation, big_sur:       "33293e6e622f0a9ce7d1d9433cf54e4aba086a292d1524fbf9217128d6109ef4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "302ec14a76dd1c1210171016e83b7dc5641c9c64c6d5ac5be1870634eb14cbf2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ccf7740d4abdfc8fe5fffaf976afb670899e53cedfa86e217ba30959a386f253"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.129/airband-0.9.129-aarch64-apple-darwin.tar.gz"
      sha256 "ea5c187a3fc56afa9240801844ae356623769b52a11ef3966fbc77ce9a1eb07f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.129/airband-0.9.129-x86_64-apple-darwin.tar.gz"
      sha256 "e1ac17e8c6d375579cddc28ea826fb9fadaa0f4db688fa8d7ea7edbf622a9290"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.129/airband-0.9.129-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f43a30275377df0726de35c7ed7eefade73303290d5df5acd0125b6ad3962404"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.129/airband-0.9.129-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "944637dfa903a278c9fe5d13a6a26c26aa181c05f413d686ed46912993a1c5c5"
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
