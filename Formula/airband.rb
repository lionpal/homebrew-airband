# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.57"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.57"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a519a6b52db59d17619a6baa22b6e76b9618a046e7ba00924dcfa54c86c28dca"
    sha256 cellar: :any_skip_relocation, big_sur:       "7d64f6b27bb01f735379ffc79a7d2e36540961709fc5c598d903a2faf896668e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "982468fce1e60e7b09bc1eba5864d72610ced02dfa35ee4a87f5d839f3f8b5f1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4b4035e67247058e8142974925326233cbaba8ac1a8098d0492426ce6abbfc58"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.57/airband-0.9.57-aarch64-apple-darwin.tar.gz"
      sha256 "3e4b899f4914dde5dbbdc75271d58fecaa92f1cfb68b5a8176054bc2b66ca2cf"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.57/airband-0.9.57-x86_64-apple-darwin.tar.gz"
      sha256 "5652a0e389f2f003fe54c44d7a4af10adf9dcfff9035977dc5b2f5eb94c3d493"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.57/airband-0.9.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e133fe454512d99940801f50ac24cf983bea47a9e00ffeafdf71e63b42627da"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.57/airband-0.9.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5231742356b43c96185811ce94d0e196a84680a1782638e234d396ecb9ee62d2"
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
