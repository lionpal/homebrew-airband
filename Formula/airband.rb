# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.122"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.122"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b2d360755eeeb656d03027a61412066f1c68e603ce9c9447df5e5c4ea6e14b00"
    sha256 cellar: :any_skip_relocation, big_sur:       "504bdae278518ae34cdbe4312c7a4307dc4b331a1b102078de36f137ca75e6fe"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "db95435cecb88e506e304823a9024bdd06872ee0dd6498f17675f15271c83433"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1ccf66dc11dd3786aa177ca2b663625ecd441ff9fa95be36a4ac1348c98f3792"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.122/airband-0.9.122-aarch64-apple-darwin.tar.gz"
      sha256 "13bf02bc2fcd0bd7ec2c96a3ce489a6cd9b69627d8c64facdd8e02d3e077eb1c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.122/airband-0.9.122-x86_64-apple-darwin.tar.gz"
      sha256 "a9a33230dd3f2bfd1e30956781ed1ef114de2ee075753f94ffe975b00b6c7ab3"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.122/airband-0.9.122-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4d5396ffcdb529782b57a5dbfdba85ecb5579207006d1df7639305b37f1d1db"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.122/airband-0.9.122-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e26485e495e87d803ccf0f4a0305c9ada6b64fe99f9e53770257d022da72472"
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
