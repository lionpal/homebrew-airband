# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.76"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.76"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c44fe8bd2a218970b11529ec6b91a02f023434f60b00c69174d3d04e74b4ac9b"
    sha256 cellar: :any_skip_relocation, big_sur:       "e8aec812458a0c952957f3e8dcaf2cbfdc7558e63299427b6bd8149baa7e428f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d3af5933b69b60b882d12423bebefb62bbe9233cade5b1dec519c2eae4e9cd4b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4fdac211bd5e1f820b1ca216a8105bce91c4d24c41ba50b91690bc9f561f1086"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.76/airband-0.9.76-aarch64-apple-darwin.tar.gz"
      sha256 "12d27b09501691827e8737b06ff3a64fa07abf442d99095a666b69a0d1b2a2ba"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.76/airband-0.9.76-x86_64-apple-darwin.tar.gz"
      sha256 "0cf29ce0872539059c7300ab257af77b9f007e79398e9f9fd65d7dc5269e5080"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.76/airband-0.9.76-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23e803ed9ab68d3aed658ffffbb1f8cbee9a1275ee9927bec5942763df396b59"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.76/airband-0.9.76-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0de993a8370b2f4a1f586767f98cdb91e1f264c452deba165ad8d2e66f394986"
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
