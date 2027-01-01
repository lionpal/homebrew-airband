# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.151"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.151"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "364aa9828031efee393c047d76422e5b9fb336b8e82943d92aacdc703a752c3f"
    sha256 cellar: :any_skip_relocation, big_sur:       "581f569b072479d084df9ab65090ab69d575cfd9e80d98a1cc66656d06e4baba"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "696a1c28709d37e13509febb730decd38d7bc0d77dd10f3a16314db57f2364e5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ea70875e4e1b3723beb192a4979a4070c3f402275d1f5be1900f54752f2e3826"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.151/airband-0.9.151-aarch64-apple-darwin.tar.gz"
      sha256 "25fb350cfda942245f9d311d87bd5ca9a59068afeb01a8e4ed76965180462e48"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.151/airband-0.9.151-x86_64-apple-darwin.tar.gz"
      sha256 "1ace7477c08a931cbd46220392459e21c25fdf64dc6007f82200da04f1f969f6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.151/airband-0.9.151-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ead11cf78bdd779dc481fe011e9aa61b2287dc2cc71e0957cfd913e3bb377c6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.151/airband-0.9.151-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d08bf1f785b1c01f543467ab4d15d99a86121c87c87ab73e6f3a2c4e9c9acf98"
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
