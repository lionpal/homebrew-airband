# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.140"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.140"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "177e9ee8c2d337d2de9239867191858304b5f4f517964b633ac67bb1e87f4027"
    sha256 cellar: :any_skip_relocation, big_sur:       "17a75bce36a508f188c107c4e36e44688f958d98336fe5d417ad78e8fbce7b4a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "69dd945a3dfd7db7c54b49f76359ffbba25ccdafa2d3fdbb92c470289c491d13"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4542314a05196e4984036d65c02e9389de7ce1578c3a28966de848db7e4c2c43"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.140/airband-0.9.140-aarch64-apple-darwin.tar.gz"
      sha256 "6080de623d6bf9a6885d52e6ff6efc53a8a273016aa1d4cf68950176add5151f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.140/airband-0.9.140-x86_64-apple-darwin.tar.gz"
      sha256 "2b03104527f3ae3fc58b2c9dc0e753fb967dbc47cf5db6ac7343645f5ea5dad8"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.140/airband-0.9.140-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecfb39f880bf9dfcedc039fb9fdddbc5e235d790afbdc8bf7944a4bf4c590efb"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.140/airband-0.9.140-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c5ba603d8f20e98f9b1bebe9cd10e8c52861ae89be897d1d9bbebefa6143110"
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
