# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.96"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.96"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6db571ffb0416060fd150f0c048bab1e66f649796cb660dc0ccc34fc4bfca36c"
    sha256 cellar: :any_skip_relocation, big_sur:       "e440ca26a03193888fb5bd7127be66b3b5a61fb044ddfd50df417cb0ec832bfd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1dc0e9ec7c57ab1e0c7f8f7d9049a124636460613a87e379cb7b5136e82955e5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7edad5f199ce799ddb0e657cd561e849b9f2e0e1e08711b39a531c08a86faca9"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.96/airband-0.9.96-aarch64-apple-darwin.tar.gz"
      sha256 "509303fe6e6a230b0f354f850a284cd341f1a07bf78c07613e871f3d26f3574d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.96/airband-0.9.96-x86_64-apple-darwin.tar.gz"
      sha256 "3b38deb007a162484f5d8cf058c708add4236c37910796dc7f65d6be91080964"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.96/airband-0.9.96-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a066db8ccb7c3809498f4eb20dd3fc88594c07420257117ae76611b17e3b7b6"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.96/airband-0.9.96-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ac7fa4e74f1fd1423914c4d79efeb392f6be7d846a78876edb8da4ae1076594"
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
