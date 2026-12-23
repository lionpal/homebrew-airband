# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.126"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.126"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "57a3ecd9b23849444b0af92b3419a1d7838079a9d359a233cb5ed1ab56d32c85"
    sha256 cellar: :any_skip_relocation, big_sur:       "44fdbb56f9f89b015eaa4b42108f330e070d421ea08edb9f589103249ddc6ae8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "68f0b8f5ef041442de4d488b7910dc86caa95b396e00305c78d75737625a9686"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "669fa52d6c191de7149d9cde649ad410ae027c7c011d5af32d14514cbf874966"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.126/airband-0.9.126-aarch64-apple-darwin.tar.gz"
      sha256 "c46a5be47f2de5de64791df1491617b718d978727b3565a48214008d5ff6a4fb"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.126/airband-0.9.126-x86_64-apple-darwin.tar.gz"
      sha256 "0adfe0fa499546223a496bf0391ebfe86c5784b8752abc3ba45a6b11d306f781"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.126/airband-0.9.126-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f56b1cf95abab24740fcdee98b6e966bab52e348800d23d09f510cfed3675725"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.126/airband-0.9.126-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6363ca6ed03422fbcf99699a1c94f62326d47548f66c9eb2fb7078ef54e1addd"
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
