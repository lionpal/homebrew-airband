# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.139"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.139"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1d9d68f7434a8a3c0fefa40425b8488c224cd3f95a6d7aaac1db1cbbfd411bd4"
    sha256 cellar: :any_skip_relocation, big_sur:       "b17bd49a223f0f73a30d9aef30169f46bccdfacd35f6a8fdb335877bd2c9f8cb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ee27a3440443914cded67930f871887c5f768ef309accbc1d9371365c6d1323c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0d350445ff07da18c4edff44576b4517d17e87f8011f966ed1ef072ad427f4e9"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.139/airband-0.9.139-aarch64-apple-darwin.tar.gz"
      sha256 "ad01fba346e9040058ef6ac2237497dd2a35e61db6a6589f767494f61fc78004"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.139/airband-0.9.139-x86_64-apple-darwin.tar.gz"
      sha256 "85a980935e510d364be19f5cfbc89db0a80ac2a6b441b523cf62ba7cd644ee19"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.139/airband-0.9.139-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c52bc1546a8db90f3d2addf87f7ae6c9b1923f8103615955d18472824d3d6b2b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.139/airband-0.9.139-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49d92a63720fb324b480f8bce6800d598cc288c127249ed683c1051e2e786521"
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
