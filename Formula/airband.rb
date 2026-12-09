# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.64"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.64"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6ab3ac204ead2f03c6d4d1d8b5c42cf481c9de1c16130f2e09cbc739fa709725"
    sha256 cellar: :any_skip_relocation, big_sur:       "a81d87616d8a7d0e22fbe4961205ae262629127144a0b2d7a73338b9a14a91f3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e22d5ac9c1f50c333450eedf3e2d110ae07bdd16f83bd656ce9ff2591f46dc1e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bedacf93ee17540b46772566b1386cb4c5558ebb3b3f9057b86031ae7ebd530d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.64/airband-0.9.64-aarch64-apple-darwin.tar.gz"
      sha256 "93957993de0446c1e7777ce5f57083e26e4f698ff3a4d1697cbd9d0067e2b2db"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.64/airband-0.9.64-x86_64-apple-darwin.tar.gz"
      sha256 "3cbbc9d5a645857f68480eeaad04c78f136d63f477209a16af535fa7f80db16e"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.64/airband-0.9.64-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72644d1f1a1fd500bcfa65a006bdbd99752b3c71307b4fbac688138e63b1d008"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.64/airband-0.9.64-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfedaab9ff283c8b27bba9e9274ff1f9c34fe4b221c78a03fbfb619eb5dd5265"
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
