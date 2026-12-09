# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.54"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.54"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0a7be63dc5a6c95e7d2522813e1541bbd53a6494d03a08e0f1e428243f9144c9"
    sha256 cellar: :any_skip_relocation, big_sur:       "c896510025a7cd19541f5733a1eb613dd99fb4c1fe3001b1f1e7feb51ea8993e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "84c562a9ea53ca12e59f308540c3fc99f52517c9c07e2201109138e1b26bc463"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4d15c7131dea107ecde2ce5adf9fb6202971090cf3291878321b110ca9f41ded"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.54/airband-0.9.54-aarch64-apple-darwin.tar.gz"
      sha256 "d280224e5b457d26fec833915d5733ade8e9f2b4b59da57adb493112bc0809cb"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.54/airband-0.9.54-x86_64-apple-darwin.tar.gz"
      sha256 "f5aad48373249eb86a285ad122ba827e95941437d7a4f9109c589a321afdefe0"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.54/airband-0.9.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b9018b83612b6e80affa4b0a8037fa1c44e5b2888015119bf557765ebb90106"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.54/airband-0.9.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27615c20e660968bcfdb09fc61a6ca989431e54c70139db2392cae14287c863b"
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
