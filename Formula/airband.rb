# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.74"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.74"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "42f0e1d65ed2dff8d455897f478fdff12105ebc01efd8674066c16773aeed2f9"
    sha256 cellar: :any_skip_relocation, big_sur:       "0205fe5f189ba8be48ff8b9fe9eb4c9aad6bc30e025d8f9c16fcbc4688246e2a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "beb0566146daae6eae024e5ecb111e4cb80ad2b7d22c89511da345b281c6367c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5268926ef59b349662ab9995eb00918a44a30d334c77d7734207d7d54ded3f63"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.74/airband-0.9.74-aarch64-apple-darwin.tar.gz"
      sha256 "a481626f25ba32966620ec1e6640ae2813a48d55b1a95419b2717847a1911397"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.74/airband-0.9.74-x86_64-apple-darwin.tar.gz"
      sha256 "4f39f1fcd0f0554bc9e2e9c36cac8c421655c8f50481dc71041889fba347e773"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.74/airband-0.9.74-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08c117dddaa06f9dfa458bbbf73b489eb261fd5ac01c4ef51bcccbd2f9cfdf77"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.74/airband-0.9.74-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0907219f21f7325690f0c96723b45291e4f4a69eadbe36c489c5003eca4083f2"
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
