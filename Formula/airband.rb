# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.143"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.143"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "54ba73c779124d455ccdbc6e45ff33955658fc2c353c7e337f12ca485222cb78"
    sha256 cellar: :any_skip_relocation, big_sur:       "09a7c6026c4ec33b562e9e673339dbc9a708270eba24ff63485fe403ea09d50c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f129f8f05b5cf109f2b5302ab392a04a227ebde74b4d45b66c219c1f551c0788"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c49cce795457997e48836c96de5420832e59a501a972bd756d7fcb8aa5153942"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.143/airband-0.9.143-aarch64-apple-darwin.tar.gz"
      sha256 "17a2fb9a1cf23460246a31683e212d8414eaad083fd6b379165b77a38f0555aa"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.143/airband-0.9.143-x86_64-apple-darwin.tar.gz"
      sha256 "025775f809a1bfb0d34984a48903e79d6d55ce95780d36f1aba62bc70e4de9ca"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.143/airband-0.9.143-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c83b72138e5391fd029139c28861bc4eaffeedb0d8711533cdf9bb4839f4c94"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.143/airband-0.9.143-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f228f60518d9f73ab2c7b1e8f34a23750b7b4a375646a10cf55e039ef51e49e0"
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
