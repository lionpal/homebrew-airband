# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.50"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.50"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cb2472fa4e98f8a8a976740c17c8cd3bf083f9297851457feca420f29521ed9c"
    sha256 cellar: :any_skip_relocation, big_sur:       "7309b8273c0bfb19c7cb25fc8e05f715cc8221c9e451bf31623e8f5ef941cb9a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6936c4a48d600ac0f6b140c90a34d1585f4a7cd5761ac0d61b7901fdab569c6c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "07c517d1ea390ba68258181d6bd24416b5577e623e0f32fe10d9db212ad4cd44"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.50/airband-0.9.50-aarch64-apple-darwin.tar.gz"
      sha256 "d7462ebdb6205cb0941df8112ebfb7728088f100a11ee1a1c212b7a03f045b9f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.50/airband-0.9.50-x86_64-apple-darwin.tar.gz"
      sha256 "b5ffcc63ed61dac9360cca449c9e3182c0bc36577eb67b39a7d6e2b39752ed63"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.50/airband-0.9.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51272abb0c9e30a7b4033ee44643e4f4316dac0578f3adf48580471c8b7e5014"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.50/airband-0.9.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0bd93ab8eaf8edba2a521564be57e05e1457f6a8cb0e8f888fa7e129800a13b9"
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
