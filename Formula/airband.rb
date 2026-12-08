# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.45"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.45"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ea5849156f5ff9eafc7f413bf66caf8a0c6f91fca124bd33339b159a52b415a8"
    sha256 cellar: :any_skip_relocation, big_sur:       "9155a94c10674b095cbf6a0c746922f8ebf9ccb3427adba06ee2adaaf8827f2e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6908873dbe077c01cc9b64c479486801f25a1f3556570f6d7e5c74cdad44e15d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a457a675daa49be56d69333e074a4baad3f8f86cd73357d13929d2aab8f81c87"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.45/airband-0.9.45-aarch64-apple-darwin.tar.gz"
      sha256 "9f2faf5e286dc823b3a6ce42bc00235898698c063230ddd0a8d21a9fd512b75a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.45/airband-0.9.45-x86_64-apple-darwin.tar.gz"
      sha256 "fb4aee3288fddf72a532b8ae3ba7e26d1b5b7cff711616fc416d040e6529fcc8"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.45/airband-0.9.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e83b166ef89281b211ad1e1cf042b211f6d1d7e3b69883f005276b66722c10a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.45/airband-0.9.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66d89f409a960699cf7245b695490334486f3479b25b045592619b397ef587d3"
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
