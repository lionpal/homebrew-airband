# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.86"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.86"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e1ac0fc9704d8d553c3eb97277b9611ed6291536586ca9619633eb9bcbf320dc"
    sha256 cellar: :any_skip_relocation, big_sur:       "15f73a3827a0f438e5b4c8c9c42f0843aa64151d6a638b735e54c7cb4a806187"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7ea1340fbc4ed8300153c2c457a7e9f4a6847f0f3fd0f5a55179937d61c59563"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "48f6c0fb935fc9b07d2a6ca49c573eaff075e97046cb3f2507cfad26b3524b9d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.86/airband-0.9.86-aarch64-apple-darwin.tar.gz"
      sha256 "5584a1523927338476f50f7cf203c19c963347a8ea7a6313d283705bbccbf426"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.86/airband-0.9.86-x86_64-apple-darwin.tar.gz"
      sha256 "64c08b16d94d89f2d0f66c6df2e09a0a01c620d8ecbae3d0bb9901faed67e280"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.86/airband-0.9.86-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21cea8e14c699255b036d301a8b37581abf44de96a259dedb2b2e3038d54a3c9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.86/airband-0.9.86-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcea7d798f2dc30dc0be808c05c3a1b066e2a5352b19ad1a4ae912b31154add4"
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
