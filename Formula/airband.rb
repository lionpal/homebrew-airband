# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.37"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.37"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "06e57234fafea61634e49eaf734c65706b32cfa07b39c475901dafd6cdd8757b"
    sha256 cellar: :any_skip_relocation, big_sur:       "c068ddddf476babdcf7a75ee37407a6232b3dcf3beedbf09e60540298ad28f4d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d2f06d0181c42d79dbe336c825a099eab0d373961c982a7e37b088a20c183f58"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d10227645a0eb395108acd0fcd7f06bb0a46a42b1946c06a76a4da96369aed2d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.37/airband-0.9.37-aarch64-apple-darwin.tar.gz"
      sha256 "5929714f8fc9cad54f1d4c3e80a43102a9757d21df8e6cf727c90ac1a347b8de"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.37/airband-0.9.37-x86_64-apple-darwin.tar.gz"
      sha256 "e9a53f785724a0f04b89870a9efc9cde8798d0056d295f8f7a772ef62bf52e3c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.37/airband-0.9.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d4da2d0cfdb90b934d6de421eaccd3a321427acd8d0033df6e465b033372d73"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.37/airband-0.9.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd0e9aa374c9c5db9202e6bb94f4b51f027bfea409a38177d8f4337cd7b7325e"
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
