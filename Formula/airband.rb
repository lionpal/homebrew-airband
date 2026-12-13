# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.92"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.92"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "44f737e56f161e369fa191c92563640db86716898df8c1de6c4e4bcd191b16a6"
    sha256 cellar: :any_skip_relocation, big_sur:       "87057f9a2a4b811c67ef4d182b68307b5e15d83a96f1430e3228ad101168d617"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f381b3d2667e0e55330d47af05cd304e2dbcd0bac4dfb6abd6ab0b59eff3c984"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5e9ab9b2b8ab422bc0669bc6e24810b2bd488938b1b59cb736a3f683eece4a48"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.92/airband-0.9.92-aarch64-apple-darwin.tar.gz"
      sha256 "425d1fb8dbc73b69ca55cdd9861cf25ee88ff871fe7ec1a4b26fa54fced65da2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.92/airband-0.9.92-x86_64-apple-darwin.tar.gz"
      sha256 "fd868388db04974c99711966f835324eb394479da84863f0dbc5637d2a8b74b6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.92/airband-0.9.92-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c007aacf4cd546f530eb5977f59fff1e3d9e56cf9b1d22e05f5406009042463"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.92/airband-0.9.92-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66dfe6b051bcb32510b22b49e3008cb85f845f9111cf66219af7b53ea2325ca5"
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
