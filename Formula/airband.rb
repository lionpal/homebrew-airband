# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.51"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.51"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "88bcefbcfd4ee4a2675d599b6fcb6bd1b5b7a6b8bc830fc52a08f37e034339ac"
    sha256 cellar: :any_skip_relocation, big_sur:       "41e27f6d7cf3f0681e58c0ee895edc77b475b80fdd6dbc4e293186605ace20ec"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ac1b7789b61ba05f0cbb294677cf9a48a80825eb4d0b2af55c086188e701c372"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "689fcfa70f7708af53aaacd345aabcf786020c2109b03f8ea1bc21bfb3ca3ab2"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.51/airband-0.9.51-aarch64-apple-darwin.tar.gz"
      sha256 "a7f21f2056477833f51f876d81f5aec9d52556bb1f4c057b213caeb5c02fd791"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.51/airband-0.9.51-x86_64-apple-darwin.tar.gz"
      sha256 "080930d615311e44c238c14ca920236da6f47b8ab304600fb4840e6786a01e53"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.51/airband-0.9.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1174eb87d8ebca7ada058ac48ce8241e0ff8e99c7285c3b0cc01f578f40ca634"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.51/airband-0.9.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "577cd7e177c336e4ee910e9ec318262b3bbfbc4714b8c770aaf5f3b0ad411adc"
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
