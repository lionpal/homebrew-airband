# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.91"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.91"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "dac8eabfbb90298765e054c0bc1c1f26c0756b0ae682da342589b1448231f08e"
    sha256 cellar: :any_skip_relocation, big_sur:       "29a80d312ef3d61045a9e2c168785a4addc763ccc6618aa29b05c5d371c63e82"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ff2849587c32a49313926e3bfadd9c06cc4f9971d5bfa155d48b82dfdd6ccb5c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "71fc02467901c9105860a145d17cb64d2f3cf04ca3cf6fe4c5394c6cc85b9fba"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.91/airband-0.9.91-aarch64-apple-darwin.tar.gz"
      sha256 "4dc46df2b0caa1be722a16ff88f2001db14343c9cc9fc298dd800fadefd63934"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.91/airband-0.9.91-x86_64-apple-darwin.tar.gz"
      sha256 "83765a8f0ba7774c36c6391dde33464ced0cb3b2542f3a358829b4ff9429fa2d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.91/airband-0.9.91-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9eecb6b15843ba480d905834f9554a73be875feffa97a144f5774db1c9c37d4"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.91/airband-0.9.91-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66f92504d3024bc257b99fd0633c4ae07210d04a29a5526cd6728c655f50c383"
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
