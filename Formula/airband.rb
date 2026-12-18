# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.108"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.108"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8907ee1b57f7a63c3c3c7179b80a69af6a0857dc9aac7169b3ebe7468345fc14"
    sha256 cellar: :any_skip_relocation, big_sur:       "109f81532d6009b209aaffafa7ed4a98bc15c4a65e4966c19f2810de3d93ea4a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "18824531f120637f2b44bea28f01f51eade68da67c5d5a6770b766de91f58218"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "21f97989519a705cb7c50c07c1fd337020c8b6eaf9f1dcbc55f0aaf510377ea1"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.108/airband-0.9.108-aarch64-apple-darwin.tar.gz"
      sha256 "079d0a0c9e38dbec7b79117d1cc65c33e04a1064923e8e1412bea1c91ba5ede4"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.108/airband-0.9.108-x86_64-apple-darwin.tar.gz"
      sha256 "8a4eb8d7826ef621d0b6a796bcf1ff22d5f9c32e7712f95abc78e975bc322f40"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.108/airband-0.9.108-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdbf9b48f2b49a319d13470f0d18d81dd2d24999752a78ef7d4d55c96f8f19c0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.108/airband-0.9.108-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d78cee11a92d9450133314fba79090dbfaf642f95a50a692688f45fb81baabe"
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
