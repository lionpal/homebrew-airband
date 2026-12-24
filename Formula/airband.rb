# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.134"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.134"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "010e7d06cf5be41ae9b76b7a672c81bc92f4d62066d7a9c063f6da71e4be9e6a"
    sha256 cellar: :any_skip_relocation, big_sur:       "6d831575114ae3f9e19e1838ede408d3e89c708605c88c0e0edc07edbc7aa914"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "49db83c960db55c6dc34a6b8f40f621ec0b49ae0ed2ec1f284e1a4e980b9cb95"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "675c1deafa9384757d2b6e5f96fd4666ff6b21c4c308888ede708aee27cf54bf"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.134/airband-0.9.134-aarch64-apple-darwin.tar.gz"
      sha256 "9b232477d5ec075c8da5ebf638322fb99d64a7c6f95779659a383f82811b2fe9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.134/airband-0.9.134-x86_64-apple-darwin.tar.gz"
      sha256 "fbb406180e69ab97e11130da3e839652f119cb5832437e32e191356299117fda"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.134/airband-0.9.134-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d2d989971c3048e7707097ad3ce03b14361cd277978eea8c74d7583e6b5d616"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.134/airband-0.9.134-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5f4610f6eaa0763dbb5c860acdaca3f478b145b0065390fb7623adfdd65ae58"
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
