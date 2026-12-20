# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.114"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.114"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0c62b2b2e67812fc225818612912b6754e228a9a59756b247a968281bb215c80"
    sha256 cellar: :any_skip_relocation, big_sur:       "447d980c6f340776388ca9468e8e9e29da3e2f684183fb677beb7b4756b845e3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c4373aa28397182b023dcba802b720e2c499ac53b658eed81544414cc40e3a6e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d70e4b9280b1beaceb57c091c148c50bd56e34e904df1e73a6f5f52b8c81b03a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.114/airband-0.9.114-aarch64-apple-darwin.tar.gz"
      sha256 "051c8143ef56cefdd730b5512ecc0ffcc7c6f8f37b3b7d75df29b18d1d4c03e9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.114/airband-0.9.114-x86_64-apple-darwin.tar.gz"
      sha256 "fc82023885c4d4a062194b6810f0d4a11f54610db837343b58867d1fb2148ddf"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.114/airband-0.9.114-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "888a7783c4a67584e76c15e89cbd578dd17df752396852cf689ceaf7cef639c5"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.114/airband-0.9.114-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c5963ad328ac6bddae51462204e4623ff2ab72dfdea59c2a3e9af681cd646b0"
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
