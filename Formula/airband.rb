# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.53"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.53"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "76f60c611bb3c54594ed1e09789835b3c68d83088bd70b5667edf12c928c66fe"
    sha256 cellar: :any_skip_relocation, big_sur:       "4e5a7bd8b1e7f748969adfd0fc937823f363830035311cd12b90ec7eb93b7fd6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c7604c95a1077fb619f81c406ada2151d53ea1a22f0c3e633155a4cc8413c5e3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d9b29f54c2c8ad831feac42ab5038d0f1038b9736363c1a4637efca7a6270310"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.53/airband-0.9.53-aarch64-apple-darwin.tar.gz"
      sha256 "ba6fc4ebf3ecc2081841845cd9a336097e0ab1f514d25fc29260c8a4a32c526e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.53/airband-0.9.53-x86_64-apple-darwin.tar.gz"
      sha256 "5c094f8adcc51b9b3c16f9c0716f6fc2038738af0414bb3a526b045eaecd8ac9"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.53/airband-0.9.53-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67989cefbbcabbbe8606e3cdb1c5cdeffde0675efbfdc25d0718ba9148b23e98"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.53/airband-0.9.53-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36047e7572c2e26f3aa6f0f8cbffa10427973680a896695c96e5defecceb76d2"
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
