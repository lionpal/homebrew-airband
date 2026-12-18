# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.106"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.106"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f8cc5b70228c502805c50738735ea45ca0bcbc96b44a70875c4cad2baa10b454"
    sha256 cellar: :any_skip_relocation, big_sur:       "4597990665631e2313ee6b5e38f53629ff5c2040b51d50feee2cef87ccc571b1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "627a8ce61f8399d85c69f8f818c5360d518eedb4c88006f4326f4d5947a6062b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "75d58afb9c9484c0fcedcabb0f8f69c4d2e5306b9243a6c2ceb5971f6b4364f7"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.106/airband-0.9.106-aarch64-apple-darwin.tar.gz"
      sha256 "3aa74b5fee9607b4ab6d0ba17246cd1c1857de1a027c510bdc6c383111f4d761"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.106/airband-0.9.106-x86_64-apple-darwin.tar.gz"
      sha256 "e4270449b70a2345bb141ecac2dfe01d8be57a6227ac6f6bead525cb5744c1bc"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.106/airband-0.9.106-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0bdbbf56a772ebb909b043d94c8bf611b360df314104b8e841fe335b76cf5bc"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.106/airband-0.9.106-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8c4da2f15c4ad5a426842794ba15784efb7db1f23201d520b2780c1a22f3bb5"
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
