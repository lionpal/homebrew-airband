# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.24"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.24"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "00156ee8b2bbf5d8d2aff3684245daa76b66c5f16a75e9ac941d1696330ee0a2"
    sha256 cellar: :any_skip_relocation, big_sur:       "e4ae5db9124c50be72bcb43fa09602ad3837742dd1f753aafda4078043bf263e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d63619f4d0f406c311e57cf4e652a16ca620f8b435538eb4a167591d28dd9812"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "56e57bbbd5ee2f979ce1c6e6ffd03dc2229c9ec6644ebeea0c32702490b205ff"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.24/airband-0.9.24-aarch64-apple-darwin.tar.gz"
      sha256 "6358cfa7658353e8fbcc2ec6f66ed8456a8b79c36ad2d6f18295f924f5cba660"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.24/airband-0.9.24-x86_64-apple-darwin.tar.gz"
      sha256 "898922943844a3f22e273ee6f11fd007c72d5688300e22e607e4c1c0bd193728"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.24/airband-0.9.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a1ccde0b71fabc50f4ead0cb0981c4b4df5445b285137b70208c3dc401e1ed5"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.24/airband-0.9.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c403170d8dddfedacf82c35e1f81919bb845a5023a81002b41b659b70a9f5dd"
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
