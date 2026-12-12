# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.83"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.83"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e2c30c7a943d679e3235ff29cfbf07d95653a3ef7aab22822a4e6126a55675c4"
    sha256 cellar: :any_skip_relocation, big_sur:       "d32e8052faef48108d917fa684dcebd5c3c33d6de8d9b9c4862537da13b47e28"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c377f4d7aab8b6df8b9f650eec0c773449e07f854006bde49508da191fc828fa"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b9461dc00c23b65ce810ed64ecbd4b70a145710c3ba06c0c555b6865117b00df"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.83/airband-0.9.83-aarch64-apple-darwin.tar.gz"
      sha256 "5bdbf43894d27d2f8bd3790bb30800f91a36e12e98e14390f68a0b98db3a7d58"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.83/airband-0.9.83-x86_64-apple-darwin.tar.gz"
      sha256 "f0b486b72557af77c844290996c698f2ba83ef3524f990e787acc27aaa637285"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.83/airband-0.9.83-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c128771ea7487f7f4e1fbd903b8ad650856f7f3b6048e8d7b1f88bff69549adc"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.83/airband-0.9.83-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b58ec23e4f31468e654eacae46fbdd6f223681cdb5496bc44a5c47d1efff27c1"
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
