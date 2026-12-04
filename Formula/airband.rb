# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.22"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.22"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "101f366a53b1c8b4f3e09006625612f342477df6f0b570de02429af807107f6e"
    sha256 cellar: :any_skip_relocation, big_sur:       "0db1df1fdd5fb7d17d6e1bf3b435bc1b13300967897145e2ad2d1cbb36c04d8d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8530c5ff6e332b3937b59a229b4ecc5ab4818590d7050ec078db9b8a6c4146c2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f1b4aab81520d805d2c7cee528def2201eb6a82b3103e8ee34422cb02db341f7"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.22/airband-0.9.22-aarch64-apple-darwin.tar.gz"
      sha256 "f23f2814b1426ca11654f10ef997032dd3d39bc07d78c26b96332fc2b4b23839"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.22/airband-0.9.22-x86_64-apple-darwin.tar.gz"
      sha256 "883d4fe19462611b5b9578a6d7cf1777d6edda5d9fd00c3a0b9b17f8502a0a90"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.22/airband-0.9.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87d2f753f1b2504cb07b971026883dff3ddf66aaa886dff61fc982a715b38063"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.22/airband-0.9.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecc60440e01d02f7ce46bd1c9761e883332c7c6ded4c0c54c8233669e1e558a7"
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
