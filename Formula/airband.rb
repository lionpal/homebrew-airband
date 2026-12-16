# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.94"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.94"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b644fb0034b69d68e5fde67a7b0652d27a51eb5ffb8363a9877396a5a193442d"
    sha256 cellar: :any_skip_relocation, big_sur:       "f0b62cc70af6d63b1e2fbcf990091ddd87aa63404da3c716e3fa0b053433308c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "917180f184768f5540aa3add661236f2de8598a1e7b8565ac0fe55570fd0c319"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d5c577ea1796e2d3044e2fa442cfab590a716fc39923314af128df0e122e29ed"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.94/airband-0.9.94-aarch64-apple-darwin.tar.gz"
      sha256 "b59ef0227f689935297ba695656a781901a6d8b8ef6f55502d250944dc7a93be"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.94/airband-0.9.94-x86_64-apple-darwin.tar.gz"
      sha256 "330492ea83874f2b80b0f4efd37a52eff754fcdbf57cc06be251e5596a264662"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.94/airband-0.9.94-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1cdc65799fe166a8fc43e584b12335e5a69b710b7a56b02637519f5e0af2289"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.94/airband-0.9.94-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3086faed6126951af6c889b5ee5cecd5933a223da215ca6ba5faaf17735d1a32"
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
