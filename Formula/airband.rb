# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.75"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.75"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cae40609a7a8f131efae59d9b798d10d70e06e3ad80574e2cc82511483f4180b"
    sha256 cellar: :any_skip_relocation, big_sur:       "4c3d297d564a2e63eddd529e81e983d058d9e9789cafe00ed8e16be7053e0187"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c3871b8c239dd2a1a06c84441317cb7679c26374c7380ea569bcbcf93b2eb21d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d46693519891fc2ad8ffd382fc9897a5d082b9c4823b9e9424dae52a40ceca3a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.75/airband-0.9.75-aarch64-apple-darwin.tar.gz"
      sha256 "72ec1ad7cc11bc9fae40ae6853298d83f29715177d563d08e4489c26e803600e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.75/airband-0.9.75-x86_64-apple-darwin.tar.gz"
      sha256 "f37bbb57e3c3076f1e817948bc5c6552d244336997888d67f3a1681649a195b0"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.75/airband-0.9.75-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a2266f964c437bb4b2ca272a666bcced918dd0d1fbfe7d91238b0b12d98e00e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.75/airband-0.9.75-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5f08b39c3429f7234e7cc3522d3303c19c4541ba328ff0af448fa78119bf1c7"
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
