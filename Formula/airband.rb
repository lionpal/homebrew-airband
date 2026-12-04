# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.21"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.21"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2f3944cf3a5a50b89ff373ec85f9ad6b7db7ba6309f97d59b446d12eda1ca512"
    sha256 cellar: :any_skip_relocation, big_sur:       "c18c228d55373ebce45900d7074d42aaad870140922de1ddfe1cba2cc6d0f0b3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "47addc23e857f20771ff02bcbaca95a4cde0c109323a800ef69220de583c6c06"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "14abc3f5bc08fa03d0ffe77aabcc373fcafe865aef6f8a6915a42cff0b048650"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.21/airband-0.9.21-aarch64-apple-darwin.tar.gz"
      sha256 "c2943ccdfcc90161808c06d52e318edb4ab6078e56fed84738646e26e9650fa0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.21/airband-0.9.21-x86_64-apple-darwin.tar.gz"
      sha256 "0e8c8e3ab97e545ec18cc9d86663f84093011ed1cbd25dd6e9564df8fb9d5374"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.21/airband-0.9.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "360e556a4520dbd2de1e199f892697aa9f51cf1b5221220c696976d5da91f46a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.21/airband-0.9.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9ae63cf886f7e47302244f0101ff35b54e18d5e758ef1e424d6722ea5e41b7c"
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
