# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.102"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.102"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ada464508f732653707fd8e5d7c0b877188154a8ce3450bfab50e7fb453aca0c"
    sha256 cellar: :any_skip_relocation, big_sur:       "680227a1e3ca35c694cacd462903df7fec7263668cee8566f63720e7a647709f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "22b61d918eb7b4f41ee52f1f9a5bc06c322c371245bb134d1314c860af82b01f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5958cf03bba09af99fed8f65701bd2976e6feb66b35ac2f3df0b671ad087a578"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.102/airband-0.9.102-aarch64-apple-darwin.tar.gz"
      sha256 "3b2c46483405e81b239514f646bab9901774cf4639ab3374682ba8b0df965404"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.102/airband-0.9.102-x86_64-apple-darwin.tar.gz"
      sha256 "5bfbef01e0a24cf16e8f026655c73975635d77fb6f7b0fae89bbbeb83a888aa6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.102/airband-0.9.102-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eef0b64ae82051f21dc9056c07d2715cbb1024c5c34db715d1bac42f49824af2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.102/airband-0.9.102-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c42090219a80a3afb8bf831735034dc2ade574a73b3338873f34bb44cfa87e4"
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
