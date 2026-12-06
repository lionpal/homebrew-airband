# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.29"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.29"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "de53bc8ddc2bb162d3dce15d447286e887966776c80951ae8d91641cde68661d"
    sha256 cellar: :any_skip_relocation, big_sur:       "e94e53092e7dac8488dc283dbf206220cb7bc20a13a62f9d10d4c874140904c5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8253ce166d1662bae45e52b5bed5f989c9658bb06d4a424fb17c90514e2de98f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "510a2b88a4abf3600aa0672c1ef8c022b41523fe2aa28912075db1b598af17f0"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.29/airband-0.9.29-aarch64-apple-darwin.tar.gz"
      sha256 "3b4138554421d7585660840d01c34afcd2360734944441f6c3da55868669b849"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.29/airband-0.9.29-x86_64-apple-darwin.tar.gz"
      sha256 "82b564a8231e2b3299ae133300f323ac7c2d01bcbe092981190630dac96ae3f7"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.29/airband-0.9.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e9e61f2a7117c5d8b01c60e06ab2e96ee8f1d050c4444f3001c126dd8b5733c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.29/airband-0.9.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dff4a4da8ae86d42ba52735031a4e5fd3a1cc3d1abd864f12a2eb617dc327615"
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
