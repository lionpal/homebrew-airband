# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.41"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.41"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "68f0c7efa8033a8d4038ad5119d80cad2c6f8c9daec6226ed8b6ddcf36109de7"
    sha256 cellar: :any_skip_relocation, big_sur:       "74a57e629a9e7c538edf25d1ec28c821548b489b5428cbeff8f160bac7877444"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "aee5766e815da4a47a70085a571c8f99e880e3dad271d9bdec2af1652a10283d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1ab1bd6031ca5b8961fa02e9c594d872f9fbf7fdb007151a737ad2751b51018a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.41/airband-0.9.41-aarch64-apple-darwin.tar.gz"
      sha256 "f2712474a092df2eb0a150b41847e97436d67a374e1a7415f15c37920ce1ca1c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.41/airband-0.9.41-x86_64-apple-darwin.tar.gz"
      sha256 "a92a8272e053ecd29a048c9dfbc42fe546aa7541a3733122ecf5ed7e3534e6b3"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.41/airband-0.9.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86ba6596a786b01273a924b9ffc4637403b6e6943bdeb7c53a7f5d149ca4c22f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.41/airband-0.9.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05b2bef1c56802e077f7ba65e046ee353bc2777fd260946a90069f8cfa888e39"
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
