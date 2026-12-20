# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.116"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.116"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "94b6f6d4c7de04e9b1a0c59d18976304dcb25d6cb753ba82244bbf785a7f01d4"
    sha256 cellar: :any_skip_relocation, big_sur:       "3ff64b6324c909bdd80a6b82d14bc091416371bbfec4f32d0f3f5529ce01494e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c41d5eb3dc45498ae612c90f19cd91e8fbf6aed655002184eff6e550042fa4fa"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "56d4b5d9ce77cfd66f765563695059552fc833f4ad486c437cf027b62dae3999"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.116/airband-0.9.116-aarch64-apple-darwin.tar.gz"
      sha256 "e836f7f8f145c33a3795c2ebd6c4e7f2ce7dced6cfd079d75e995f1512eb99c8"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.116/airband-0.9.116-x86_64-apple-darwin.tar.gz"
      sha256 "e8f2eba88cba0e445ddfc2201ebb04e75c516ce4c2b7462ba6140c724fd0d702"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.116/airband-0.9.116-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fecf24875b4469905102ec5c208aceaaade6fa8236c046d73de9a023ea11fe5"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.116/airband-0.9.116-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fca2bf277b309d9b5f33d8285c8cac823d6598bce9b7768a3f9625b307a7956a"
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
