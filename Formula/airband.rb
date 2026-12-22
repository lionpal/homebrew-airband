# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.121"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.121"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "da48ec1f029727870a644907d64a4f3f24638f8e0251d78dbe3f0af53ca6a771"
    sha256 cellar: :any_skip_relocation, big_sur:       "2dafa8cc035936da96143d70bd6ad7f43990d5cc8220d5045e535d67dd326e35"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3ee9a64cb1ca9516c4e58924f439eb3c5123dbd821f456e03814225a1d7edeff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1fd0136abdd33b91d4a2772ffb7a05b4121eefba5b2a84be2dd611764b772e4e"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.121/airband-0.9.121-aarch64-apple-darwin.tar.gz"
      sha256 "181c7ee8de53af20372cca21b9a73fb2b4437f11af2a1ba7aa7ec79203b775bd"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.121/airband-0.9.121-x86_64-apple-darwin.tar.gz"
      sha256 "0ef4656a78f81ec78a810bf923de397b9701d0749f7f1941b4cb6f4e68257f74"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.121/airband-0.9.121-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0ddd407ecc2d4f74da5612ab6d51e7973afbc7e1e4870422cb0df31931555db"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.121/airband-0.9.121-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "291af6a1682d653c69f7713aca7e010e55156f11318394d044d1fcf97cd4f279"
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
