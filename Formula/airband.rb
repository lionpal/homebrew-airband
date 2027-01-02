# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.153"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.153"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6864428d4dcec902bfaa6834ee9fac96ffdecbf421565840e3920b042da68471"
    sha256 cellar: :any_skip_relocation, big_sur:       "1adb6cf029790c457e7a4b5a8d75f8b276e0b90bb5ee4be7bda93e6def09f8c3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "fd06f631e88966a4ade49a14a1270d9718b82c697fcb4a2f634583e19f62b73a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c2af9cfcf5326bc2740ab6d3ffcec014ab291384f479ee10ebe535b23edb6af3"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.153/airband-0.9.153-aarch64-apple-darwin.tar.gz"
      sha256 "034a9b7f4686b4ef50c92239222626f16b6626ea4ce3102c5461d73d5cfd055c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.153/airband-0.9.153-x86_64-apple-darwin.tar.gz"
      sha256 "12f6133a1c23c0efdb66c33bd7bc4656b1e85b116f5ec896c8bc7d6d94ac51a7"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.153/airband-0.9.153-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9b2a37e8b61703059c03cb8f5a9a9121a50d22842b1942058621b29b95cbb85"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.153/airband-0.9.153-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42e0c3eece63d5d292684c5859cd0a30cdd841086a7aaec0fc94f49358e322a0"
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
