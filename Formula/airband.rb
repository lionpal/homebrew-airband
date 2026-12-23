# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.127"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.127"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e5ea8b94cfff5e08b80662a4c0011d96d9ef8502a5f3cae1f95216d3728ca888"
    sha256 cellar: :any_skip_relocation, big_sur:       "c8d661d98942645f5c6fcf6897d049e336f50007945c8a875ffc98e01c0c20a1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f42b044d2a668291227c0b425e30cf84549f41927aecb8d1578bac752e84cfdf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6f8b19e6faeea349fde23a19fdecaf369b077127db5216542eb34709672d23bd"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.127/airband-0.9.127-aarch64-apple-darwin.tar.gz"
      sha256 "dda1974005e796f3fd6329c3efc6b1246361a459296ff559dceef2573c2555ad"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.127/airband-0.9.127-x86_64-apple-darwin.tar.gz"
      sha256 "ac34d70ed8e8fb7366d50d2ead6baa149648ff85d074769ec83a4721cc155bb2"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.127/airband-0.9.127-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7980e3b6277931f00e41f5d5548cbabed3433c5ea37b32bfff08efcc4ae1f9e2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.127/airband-0.9.127-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e323ccfaa86a82f4fc12a2ecc118c2ea5f5526afaa9dc363391f9f44012bef1c"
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
