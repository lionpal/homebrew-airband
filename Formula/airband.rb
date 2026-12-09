# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.59"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.59"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "527fec5528ab43af9653ead5d9f45561465ca26cfd224e2772ac21144a0cc3f2"
    sha256 cellar: :any_skip_relocation, big_sur:       "6b618033bc04a0f4d264c76c9cd0b9dd5deef67bcd2eb17deb3e4c834c39164e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2134edb4e1124f1473fb6bedaa0d82c630eb3d90b7d254bce913f99eb6e052e3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "38f01ae3f26289b7451ea097dfad43ba2cb52c959ffd8916632be5a5b95ceb14"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.59/airband-0.9.59-aarch64-apple-darwin.tar.gz"
      sha256 "57dc33d568a7d3d4dfa543c652dd80595b630abd055e11fd9a946604d2d1c48c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.59/airband-0.9.59-x86_64-apple-darwin.tar.gz"
      sha256 "33a5e95340d7d5805f30aa35618c485d35b5ea1f8d4bdf51b22a2216d89205ed"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.59/airband-0.9.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9561ba38799a4d2bbabd12210c67c5c8b95f7b065c1d91fc18fdd6a3690229b2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.59/airband-0.9.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93f12eb1203a9b61580ef6a073f5216659cb75597bc8b375c622dca435fe7d04"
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
