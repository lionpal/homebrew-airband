# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.124"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.124"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3ff9ef7978d0bcf40a5001eec7e9c5902430339a94510f5024d2b1f1b0ba0020"
    sha256 cellar: :any_skip_relocation, big_sur:       "15db0117b4e150b00c36267f303e5199c8af9980cef1f88db2b3504c12cd9d71"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f8a29feebe4b017a6db0c70dfac3a02c9d82b43a7bdb981a18ff0d30772ee2af"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0c65281c31d2dcfaeeace65ae9763a86921bcf2f92bf10dc62cab05a3c5d1708"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.124/airband-0.9.124-aarch64-apple-darwin.tar.gz"
      sha256 "a1c1af50097b1b2399e6d7c637608bb5d9039a847243620b3090bb77149b155d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.124/airband-0.9.124-x86_64-apple-darwin.tar.gz"
      sha256 "f114c789c15a2a1a83b494eba98fb8e328fd5775476a850c681fa4009a20b886"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.124/airband-0.9.124-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b5a9bfd70746420635461f20f647519966a3d5eb296a484445260e235080e6d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.124/airband-0.9.124-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9053c1b82d0e1f31264785cb95ce094c99807c8b6ed33778801f3942b1a3e79d"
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
