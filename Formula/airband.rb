# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.36"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.36"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a6ae01ae8a7d368d6c89bd9db8a4d761c27814e79b80e5feb2cfc0c94c616d81"
    sha256 cellar: :any_skip_relocation, big_sur:       "8e4a4e2b3d080c69c6ede22f47a0bd6002c965d651771491169dc9bad0f6a89b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c3373a7d04da5e8e7feeada6f33edca72abab3b971d551da7407131c19877008"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "548be472ee7442b5353b1ec59175083e225103adcc35e72d7eed10528752dd2a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.36/airband-0.9.36-aarch64-apple-darwin.tar.gz"
      sha256 "a983383a85254c7c5b7a51845e0894ac766db7f0c6805da3fa6ce1b6910444bb"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.36/airband-0.9.36-x86_64-apple-darwin.tar.gz"
      sha256 "d8d233401063d32bf28350d79679ea1788ecadda1505012e20f11f080008f2a4"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.36/airband-0.9.36-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8c6e3b76753cc01eab9612c894c4bf2b749cad88b41721199866ca3e7be12b1"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.36/airband-0.9.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c80cdfd52094299967058d1d43d016ec54df060ab6063fd9f4fc919090929776"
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
