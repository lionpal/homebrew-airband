# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.87"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.87"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "591e1828a903e1aac289a9868846f6927612ffb43bc40273135f200804573056"
    sha256 cellar: :any_skip_relocation, big_sur:       "fdd9c99f995294a551c703d657cecade85b64eb51b955a1b0fdfa86704e97318"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "19b30435f4f8b906551032d6b0000c3390fa6a30b739e1ceec038a6ae44f9d50"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4c4f2b0d95f065b60ddf7d5a4cff5c081d95f33b1b424e91abf49f8fbdc63497"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.87/airband-0.9.87-aarch64-apple-darwin.tar.gz"
      sha256 "893f83b21b5ea568ba5d84ebced9d695052769f786b6f130f2159184ae39f03b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.87/airband-0.9.87-x86_64-apple-darwin.tar.gz"
      sha256 "3f572622c837c5cf37c80e515c771154728ee2ff50166b97874cebb57a2562b9"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.87/airband-0.9.87-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d16dcc4ee039ee57d01db96ce1b699a97fd5a83a7f1129a9225c2e14f89d65f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.87/airband-0.9.87-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d191db7466eec3aa1d8b4c5643b68c0ebf066b08d0bf4cfe1f099e811c239e31"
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
