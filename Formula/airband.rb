# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.131"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.131"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "edf517736cef6d2a16aa18cdfa68abaa78f9af44d60aa63493af20574c79b301"
    sha256 cellar: :any_skip_relocation, big_sur:       "5be0302577a2663249502986dab867328fc94a03bb343945bff5d82cb9ec10e2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "62670140557956314fe159f459677fd685dd5b7ffc7347444865f93ceb10d7a6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "01aba29796db62031d11478ee2790e3adfdda15e690d6ca57852869c5e43e45c"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.131/airband-0.9.131-aarch64-apple-darwin.tar.gz"
      sha256 "ff15577b631ae31bd330bb2ebafc5d7073c819855b3d297d85f607ced5b0229f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.131/airband-0.9.131-x86_64-apple-darwin.tar.gz"
      sha256 "5af5bc8e9947a5f15fe0519e9a1bb3a89730d5fb5852d52ed8c46ffecaa5ecd9"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.131/airband-0.9.131-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0dd5ceb335914813e0218be397425314df788c6ca079f6cdb36ed6591d37f3d6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.131/airband-0.9.131-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04f6aeb31c1e5a01405d5e25a3a2026b2e7ac8b220e0e2b68a4a27e634748fb2"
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
