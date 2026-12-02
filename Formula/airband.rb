# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.11"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.11"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5a697c897a32cc0b9395d07765e3157b5d20faf23190862a49a5c472138e9bba"
    sha256 cellar: :any_skip_relocation, big_sur:       "51484b892e9c419578d6360347339374ff805f739ba13091807bb0d86ec43ba8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dbed63e92926f2a7ef89a66aa9384d9e488060cc245087e7511a6f757c327260"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "02b4ba9cb4922bda05e51061445ccd72ffd8742486d314dd4f9d8e6d0cb43019"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.11/airband-0.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "49691fee93c11bc22c24fff4ea4be18178759d0c9bb2ef1f9f66aa9459ef34eb"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.11/airband-0.9.11-x86_64-apple-darwin.tar.gz"
      sha256 "b348f95801c8b4cee287a92552750827c14e5fc3b6f259e045946c3120b820cb"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.11/airband-0.9.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48b2d14303b7e748c72ebde7af3026202ad0d72d47d2f832aec178bf0563fc24"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.11/airband-0.9.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9d73ef0a97dcc37d73eec40af4620414d89e87c1bc61fc2aa996c71160bb352"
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
