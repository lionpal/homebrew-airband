# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.150"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.150"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cff159fd96abebd315b16a2f58fa73e3f7e80f7f0ac972b51d8b2ecb2206b7ff"
    sha256 cellar: :any_skip_relocation, big_sur:       "730478a7ad205b3479d6407284556d4735ddd4162b06fed051369df1cbcf4a47"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "71847a303641093e56e8d7c6d28d7b24cef1428e8f496e60d4b0dc88f9b3afff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7819012125a57777281dd1dbef70d9c034f73a968ca6cf8cd5eda0e85ea4dd69"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.150/airband-0.9.150-aarch64-apple-darwin.tar.gz"
      sha256 "d31fbbd93f96644883b0d830ab732cbf353a2bd4fd6cdf0189e95a53c13a1d01"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.150/airband-0.9.150-x86_64-apple-darwin.tar.gz"
      sha256 "9464b29d2c2c920b59a085c24c18d8e4d475f4799c42d093b90e2e5bb6aedf1c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.150/airband-0.9.150-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ff8f1cb8a4cfbe855aa3b49613e53534497e9fd6b6d5ed4f7947825c7983ae7"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.150/airband-0.9.150-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa38fe82bfbc4704b679fd79d11b84ad4a5b949fc3b3b6c356a7f4b835fc4da9"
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
