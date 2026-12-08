# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.46"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.46"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fa420f1535193f7a70366ac80af27ed645da3c74102f6def388752818197d262"
    sha256 cellar: :any_skip_relocation, big_sur:       "b9c3a13762a7d1afbc495b12edd9288aa291ffc1c3cf476b848e1644c7a0b6af"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8adb07dac728f3cd727dffb76fd2312b712ab1f18611666183d535dbea4f1ea3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "41bb45799621fb1e845a915110b3efaf441e63a091beadfc256bae5f708aea3e"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.46/airband-0.9.46-aarch64-apple-darwin.tar.gz"
      sha256 "1e431593e609662251f0bda584d548cce17ecfceefa49ca4923f440a6b63aaa0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.46/airband-0.9.46-x86_64-apple-darwin.tar.gz"
      sha256 "34a29a2455e332d3d0bb49e6c7abb2243a8d42497b6094cec92c65fe507b2f1f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.46/airband-0.9.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "33136b59672f8abd7450fe1423a3654f1b5b0335f99a00d25448d31b0ff0db7e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.46/airband-0.9.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40317929b471e7bd34df659e4392a0f22c6f7220fb608cee0a7e082cfb85d4c7"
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
