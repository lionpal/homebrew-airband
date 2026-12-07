# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.32"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.32"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f907aa7b01db4faf69906c7d739a8cb681bb1ee1ebc55fa77db3cff1f7557505"
    sha256 cellar: :any_skip_relocation, big_sur:       "33516d9b570834e02c9662102dc124a88d9c659d7d7c37ae9eb134b1800b603a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d05a886859a8a506c5f0486a26442374bcc67250142c223e20b20124ff60f3a6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7fff4d8ffae2def9e471aa4c9b41f8d81a7c2ca890dba3679b0f92fb636e1047"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.32/airband-0.9.32-aarch64-apple-darwin.tar.gz"
      sha256 "f1319412dd0a7dd4bf58807a44909be81b2d64b7805af764bd89acc7184af069"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.32/airband-0.9.32-x86_64-apple-darwin.tar.gz"
      sha256 "b4b1673720663c7c00c11412020cc23e2b31cf5d4bfb741d73bf241fda419b96"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.32/airband-0.9.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed51e77a30a1f12a43b80aec0ef21f50b5f1d79b48dbf3d1ed9f4cb64fa158ab"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.32/airband-0.9.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99899ac399b578a21f85d79007862270a34b299565ae11f0eb98d792a8711a5a"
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
