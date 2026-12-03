# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.16"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.16"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b915ea1ff7f14981243d5173f765ab86e96158bfaafb7ee4df06d82709123f42"
    sha256 cellar: :any_skip_relocation, big_sur:       "14c63ad31ad683c9be5294beab500f3fa024a8ab9a72c45dee3091a564b9f1a7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "69672522989052cb4890819a83fd2e2f9e63c1f2f7bc0a7c817933e770211849"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1d23ee63bcf0ac711f9d6ca1cddfaedc2a6ec0a33761662e33a967e3521913e0"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.16/airband-0.9.16-aarch64-apple-darwin.tar.gz"
      sha256 "f73d90ce387ce07ec88e17ea6ac6cffa3ea6ac9cd78697e75e41d8312e9fc0dd"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.16/airband-0.9.16-x86_64-apple-darwin.tar.gz"
      sha256 "8e54ce021191a975ca03c2df9681c65602afd7879a8856549400cc8910ae200e"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.16/airband-0.9.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5f3e16ec88cc866b56e04ef92232497b2c44e077cae5b3e2c9e86275898af0a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.16/airband-0.9.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e8979983e591ecda445ac8e31e1d53091e30608c0f29013283a720bc086de45"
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
