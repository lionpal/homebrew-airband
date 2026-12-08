# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.48"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.48"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "88237d1ab297e86c793f0ddcdb7d3c55df4521085563984784c1c0423eeedcf5"
    sha256 cellar: :any_skip_relocation, big_sur:       "0245546e66e838c42e86e544259dd045e9ced88502b402aa0fcfdcd25f53dddd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d3c96f8e003709d66e5d6b4e85d96008a5dda8000c3f230ecb32011b4cc3b0ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f95f4c2e2ff57fdecaa91d7a3e6a46b0bbf80e3270c9643cd713677d3c8de26b"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.48/airband-0.9.48-aarch64-apple-darwin.tar.gz"
      sha256 "c4307a16c40ebf62c9c7ae6afe81ed509f7154482de89e11b90183312d452b8c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.48/airband-0.9.48-x86_64-apple-darwin.tar.gz"
      sha256 "46baa1b29679cacee880a9db24902e077353c7421542c32503fcf1c4df3e9482"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.48/airband-0.9.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a629abba781267ad438283f607c6446a47d0fbc48af83c55a46824827c054f5c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.48/airband-0.9.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28b9b7ff8cbb2f9182661fe4901f42f670588fd5c325a8177291ee647801a23e"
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
