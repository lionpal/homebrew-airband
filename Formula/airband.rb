# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.14"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.14"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f40f9d6505805a506cc65595c64f5c31a4624770697eb875d689f985684fd718"
    sha256 cellar: :any_skip_relocation, big_sur:       "e69ed131ceeafe999c0c7507c8188d8b6df5fffcebfb5ff2373ccbd1c58709ff"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a04055f50daf085d309011258b7b66e1ad0e967310830933261fb42016ee51dc"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d659e77e9036933305f71be0557ad846d336a8a59457647ad17f0d3477544eae"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.14/airband-0.9.14-aarch64-apple-darwin.tar.gz"
      sha256 "96686fc61540e80b7bacb2a4f066cb3753d55fb376188d8c8d82e0659a317030"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.14/airband-0.9.14-x86_64-apple-darwin.tar.gz"
      sha256 "6e538d2de70bd0de0cadb368eca4504fc0e99919e04d7c07bc0e573e0baa0c82"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.14/airband-0.9.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba9fe98001b692679ef7de6c4084fdc8dbd2994a0fa49e07c6d2d0879714311f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.14/airband-0.9.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6eecbd97edb1fca0c55619ad9b604af4cda17892cbbca1d746d39aa22bd42d5"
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
