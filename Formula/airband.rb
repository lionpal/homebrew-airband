# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.115"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.115"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5db732c4d1fc9492ba02de2e7488b409c4ddae9e13c7769649361637ed4831f5"
    sha256 cellar: :any_skip_relocation, big_sur:       "891591768eef71bcd23994a63ebebb0ee0154394ee2d7609a8f4ad5e37264a6e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ce375fc2f9ad75570e56e2e0f616d7cc8f4ec9513a344bdc2abfbc7f9e775f17"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ed3b0d1887d12cd8b9a7e4bdefb4edb89e71c1aa517b11a7b9d7534baefcac11"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.115/airband-0.9.115-aarch64-apple-darwin.tar.gz"
      sha256 "8d4e4b7d38d2655c1881422641375988159c32a83d63bd9be7da2188fe9d1d84"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.115/airband-0.9.115-x86_64-apple-darwin.tar.gz"
      sha256 "e76848a6d0fa9117c913cdcf78883d4c625473a573ece814eff219932b77a51a"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.115/airband-0.9.115-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5ec747c54ff635e07dd5481b57ed39fd888c090f841b5f0aecf1d8b640725ce"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.115/airband-0.9.115-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac1a88a027edf933baa8afc1e3a3d616309496deb3a19c35f443d99e25915b85"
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
