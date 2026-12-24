# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.135"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.135"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8f8400d7d68e03533d0e638b117053dc7b7cb0ff0ccfe735357abf77fdd6f3ac"
    sha256 cellar: :any_skip_relocation, big_sur:       "31679fe03cd1c3ca428899ff073289d9ed1cc91260fa95d5c609aed31a3f36f4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3ec6f0744351ea36ba94f9a275cf276c15a33bff42ac9f57dfc4e1f0f034d82e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9fc078ed5624387681fd21be571cd08822638c5ac0231d7f078cbe29e8aa6988"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.135/airband-0.9.135-aarch64-apple-darwin.tar.gz"
      sha256 "ed773aa224d3fb5a9feb2c4d7edd93c5892e29b3ac7b2c43fc7c95cbd99d9899"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.135/airband-0.9.135-x86_64-apple-darwin.tar.gz"
      sha256 "ab2110cf175df9118166338c53c97c5ef70497a80ea0f98b2ca5583478317530"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.135/airband-0.9.135-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad392a9dea9b9606198857dcde31686118405d883775dbd88dae72da052338e8"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.135/airband-0.9.135-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "786c739ab4c454a961f0faa2beae739c2918d2e16232f5569ff9998022370593"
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
