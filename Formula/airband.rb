# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.142"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.142"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8ae50a9e48a00b95da2c8c3fd589dedda67442321b26b2ba8a2aa0d894c20d00"
    sha256 cellar: :any_skip_relocation, big_sur:       "913ab86c5d63fa4b53c9f68ace2f350ca961a13ab1bba948c050bed46dc7a23b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "75035202233205f754c5dcd5b38d599fcd92cb14e2e55fbdde3677a0fff9ddc3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b8f9951bf1380059093d5d7ba67771c7e9df6fb4d7f86d0e511967fa3e6685db"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.142/airband-0.9.142-aarch64-apple-darwin.tar.gz"
      sha256 "20d814af42dfbcbc39fde1fc99aad860f056d0b28b1a94ab589cb0c90f5b8c26"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.142/airband-0.9.142-x86_64-apple-darwin.tar.gz"
      sha256 "3b1e6fd4bdf81e8b873597a55667d093405dcac34f3ee82c48fea1e5b5657b6c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.142/airband-0.9.142-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "885487628c1de9c65f8e3b5909ab59e65e17fb1d4be98b7867c25b2e2ea56071"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.142/airband-0.9.142-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4eada6e49c4fd2a6c78d61be8eb2efff3908b8f2b5281d96adac0b379cf53421"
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
