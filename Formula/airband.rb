# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.80"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.80"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "78ea36c473767faf62cdec1162417d7c795665ad4c1bae9e046d4c48fd687a3d"
    sha256 cellar: :any_skip_relocation, big_sur:       "0972e303b1c1124caecfca952daaf019bccaf664b6a9cf0e2f550ff1e137b782"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "29ef1cf9a4ed325adefa507fc4744f1a2c21bfe86983c34eaf4e066865f1073e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ff2131d13c64b6951e51d454cfb14d1feac95dcc769b916656d282d9cafb864c"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.80/airband-0.9.80-aarch64-apple-darwin.tar.gz"
      sha256 "1a2520daa31515e674076397a8e7f79312bb515fe136a6397eb81a372bd374de"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.80/airband-0.9.80-x86_64-apple-darwin.tar.gz"
      sha256 "2e0b0e3986bdcc5fca01f2aaa483ff0cbb6cbbda6c0edf5273b05e21d5e7f1fc"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.80/airband-0.9.80-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e68e163a5e2312e2b3058e3eccad48dc33ab2d29b718e198eca3c15d36973813"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.80/airband-0.9.80-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0a8bdaa38f9744c1996c5c3a566e1daa520b15ef628b44e51b1fa82eff63f01"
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
