# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.43"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.43"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cc4a46ad562f47efb75fbe7bc7b15eb2ab16d5fbb3185572a8afd87c7dcf2001"
    sha256 cellar: :any_skip_relocation, big_sur:       "151dfebf04bcdad596fbd8c6a5256081527daf4e5dd17b8d9fa818d3acbce717"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7a8c3f2712127a89f22c745aab7f8830315e1cf944d649c35f9bc030eaf5c7ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2da9093e5611a7dc9f34912463dc0cdd361affe68cc430f8a63bd1d86bbb5ab8"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.43/airband-0.9.43-aarch64-apple-darwin.tar.gz"
      sha256 "40a5ac943121e87c3570cb5a1f308645cc52b77cc3f2d3bc85206455b25e8333"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.43/airband-0.9.43-x86_64-apple-darwin.tar.gz"
      sha256 "7c439ea05e74790306e80539d0a5dcfbc1c80fb576781599ceb5578f46392d2f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.43/airband-0.9.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "540600c6ec8fde2e8aff226cfcf4072675e7aff9ae1456441a5641ad8512deb0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.43/airband-0.9.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68f1b9fc43c50877e0f54b557b67817ec0680447664054e1db3aafe814e568ee"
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
