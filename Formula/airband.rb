# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.20"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.20"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2dd574e0e27a520e9d179a21da55ac8b95cbd9b8b49ca729660d1c88193df67b"
    sha256 cellar: :any_skip_relocation, big_sur:       "f21f21867b3282bfff8e929ac824d3793775cf027ebf491af7664eb84aef27d1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "32289eff7d177407f44fa1ddcd1b73aa20c303d83b8f3444dfd4cb287d703e78"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "281b10370db4b7195048440d175c44f320074b53663dc2d4139fa2304b8ad7dd"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.20/airband-0.9.20-aarch64-apple-darwin.tar.gz"
      sha256 "bbd698a7c33e1e46d22f8509b46c91c853d0586921c0a149657042d50af90e50"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.20/airband-0.9.20-x86_64-apple-darwin.tar.gz"
      sha256 "c80c7660d077d91ba17c4e5d7da98ca25e1f8d976a068a760032f5046dadc66a"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.20/airband-0.9.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96009e2b71cf66caec5a3fdcffb4262ff0218236c06faa5d060ad906d1bde933"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.20/airband-0.9.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "739ed381457d4e93a2ca4ee174bfff2cdd74daa2b2365c113ee95d3e1dd30dfb"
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
