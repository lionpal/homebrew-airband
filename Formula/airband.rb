# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.125"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.125"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8a3ee065d77e997fbcda2d698cce2202d554605d5dcbabcafa4130e61e942976"
    sha256 cellar: :any_skip_relocation, big_sur:       "c154b5c706add318bf31fa95f7516961469c16d9281f392d0c74b43480423810"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "281b8165cbede205535c0c813c31afbc633ec0eb1a4da3790854867327236fb7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "72b9e3d81329512741f6d53249235a5df56d597e8a67ef2b06950c890ffaad9b"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.125/airband-0.9.125-aarch64-apple-darwin.tar.gz"
      sha256 "61c530de2bfe92be19a9f096869f75bb11b9df35d111b4c74d38d7493bfef231"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.125/airband-0.9.125-x86_64-apple-darwin.tar.gz"
      sha256 "824402d22982e9eb5bec9531c5bcb7bf4136e0381768ceb345fe04122df1d723"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.125/airband-0.9.125-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efb3e6c051af5ce13ed78f66fe38838ef9746eb33ecfe440cd9dc380bbbc0bb0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.125/airband-0.9.125-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cd4fd148756b9c037380832d918885bd9d719b0c9b076726512a1c0807ab5ee"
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
