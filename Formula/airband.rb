# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.95"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.95"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "99ef6b8c445237fcacb79668fb9e3648501e818bfc68762e39e4abdae9e9dcc7"
    sha256 cellar: :any_skip_relocation, big_sur:       "5c4c730e3f91a95e0cfdc8c657265757996d0d6e756c14975d0cb54f48c90e33"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7f6159a3172f3d56a5ebfc733a009927bc1c8fee5aadc6dfadded2d164aca835"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a0a10db65ba293d72f6499401f7273f48a9d883eda96a800490fd253d9b4be28"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.95/airband-0.9.95-aarch64-apple-darwin.tar.gz"
      sha256 "d82628861e9fc35b20896f9f8c02a3ee38d6185161f5018e1f5a24c87247d011"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.95/airband-0.9.95-x86_64-apple-darwin.tar.gz"
      sha256 "d344bf8eb03688fc62e4c7f0175af7f33120552e9cb75bcb96f7e981e6253f14"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.95/airband-0.9.95-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5bebd9b5e3f790966a3961414c5f1f608c8390f3c8959581a18457e44a760e7e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.95/airband-0.9.95-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0f8441aa83c6e4df24b3082239c1ff2e6f316b03eee7d604d796bc43916a8e3"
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
