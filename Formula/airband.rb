# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.98"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.98"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c0fd700d5c52f12e348311f4a578243bbed205d640c7d314ae8aa500270113d2"
    sha256 cellar: :any_skip_relocation, big_sur:       "e8c4610b8fa90d144afda404b9fb76f80ee112b5946774a49b6521b6220fee9b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3ca4df579595bad834968ff107b0fa458b73d40cfec9bc5a7becdcec23b589ed"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "743425e60e04ee88817f4e4955cdc9ed09a77c78ca08525fb2c67dfb5435cd05"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.98/airband-0.9.98-aarch64-apple-darwin.tar.gz"
      sha256 "4ef0b70091c18b0d6089557ad7c9c516d3915ad19685b10f38850f5f1acde1c3"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.98/airband-0.9.98-x86_64-apple-darwin.tar.gz"
      sha256 "1981b0088ee4e90df1919ac1a63b7f5740c9b79216ae4e544c663b186757c3f5"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.98/airband-0.9.98-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "656448efbea4528d692a17706f9c2dc19b7954c808bc446b70d7c5b7dca6e2f2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.98/airband-0.9.98-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13ada88f0f073bc40eabe00b3775e1f7af0b27cb5249a80976cfe0ae8ef46e6a"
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
