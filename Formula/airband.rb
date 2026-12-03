# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.13"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.13"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b9280c169d41645953117c3fdd803dae4f174a73ed10a3e0c48e9f1b1d1438a9"
    sha256 cellar: :any_skip_relocation, big_sur:       "5dd38b878013156551517891564143e9b41ad92934c28706ff8717862bca5a37"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "75f73364468ba521419ce9ff34cc328576b3cd852b8df8a0ede7130e5e8d52c7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a890913e068a1b3d1acc938619dfc07779fba4e3abb8e1cf42163a9b0abc0be3"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.13/airband-0.9.13-aarch64-apple-darwin.tar.gz"
      sha256 "ece9a6b5e9869261ec5ce8bff327db24e42a1be9388902b3b510e7405214f4f8"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.13/airband-0.9.13-x86_64-apple-darwin.tar.gz"
      sha256 "9723b6a4ff76a2f90521a2421673fd624968970d8a3c193220664e0f3139592f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.13/airband-0.9.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5b15dcdcdcada47021e3b5e1505ed33dbcf14d2291bb58f6adc25bf3742d655"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.13/airband-0.9.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce6b8fadd80ded112e7af3bb24054078e39a0d09d9931f460ac9dce71658e214"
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
