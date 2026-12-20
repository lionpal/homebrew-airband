# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.117"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.117"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8855ca8e5b00b9015e43f2653d8e03347606e557d7824061d319e43c74cb765d"
    sha256 cellar: :any_skip_relocation, big_sur:       "c0ea77ee8bf73168935e25af1449a877a1499044445d019d202e02bd4a986512"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d3d69f22cdad66ca24bfdbda3941e8c1376218e094100d10718ae00a2c4209ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "814336d061768271b39e191ba1867e9faf66d5a1994c3abd2607abf2859cec7f"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.117/airband-0.9.117-aarch64-apple-darwin.tar.gz"
      sha256 "b49dd243e9963bff8304e06faec4e52ba1c0c7349ce90e40f95fa975df10b166"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.117/airband-0.9.117-x86_64-apple-darwin.tar.gz"
      sha256 "a1d831cc245e9af53f761acebdf7ec9a0a2650f273df990cc1f19d91de1db695"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.117/airband-0.9.117-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1087df7b18fb766e2e4eba9c39292a3e7db2d22623ca9b96660eca9d65a632fe"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.117/airband-0.9.117-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc120b727c7b5a8ee487096733a0f30ddb54b13728331a45324d9be80d744a81"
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
