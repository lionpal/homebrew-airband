# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.123"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.123"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "740e3960681a989c8e6a9a70fb259c6889875a1fddd882ca2e6a1d64d5044c3e"
    sha256 cellar: :any_skip_relocation, big_sur:       "2b17344dd0bd850bc1c267ed08560bdf449a8147c0f9677e3738b91722e5c0fc"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "74b46dbc36b6b658ae884583f6687eee3213fb84c91e69e66b695a75ec7f931e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2d53e766e16fb1da9b6bbece82c1f938b0f7d3c0da8f1b90d99675d445f677fb"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.123/airband-0.9.123-aarch64-apple-darwin.tar.gz"
      sha256 "8e9fe58e8d50bf0b349c7347fb2878c017bf0ec7f6fa0fc6af1178de3c9f641c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.123/airband-0.9.123-x86_64-apple-darwin.tar.gz"
      sha256 "afbd78b3acac45c466419882e9fe3a14f9f4be46c0ffc58f6887182a0ba81d51"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.123/airband-0.9.123-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c844726e1ef30c52ff7c98bba970b89dd3714ca02379da556fa59e2d8d00800e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.123/airband-0.9.123-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9498ed031c5b838c9f7869ce00f6e177e00d6145896ce7bd6ceaf403f2f71984"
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
