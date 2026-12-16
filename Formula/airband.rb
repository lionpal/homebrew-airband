# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.97"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.97"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f224664ab35fcf296574744cd52925e2b20cf8f1366b3dad9d94bd0991ef4c16"
    sha256 cellar: :any_skip_relocation, big_sur:       "10494e54d5ad27bfc837d49226eef16a8f66725fdc5443f2496b29cf33aef218"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "59fccd023b8f8142056cae0ab0ea4a0aad28a595c5c28ab5fcc7cdc6fa2d6c9b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5c82b1078bd515bd12c35d8971c7fc31295694394c06c0d6167a51f1305d219a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.97/airband-0.9.97-aarch64-apple-darwin.tar.gz"
      sha256 "de323090cbe5c5c4f547ee0044f05cd09d101a80524da7f46a13fb2d05eb73e2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.97/airband-0.9.97-x86_64-apple-darwin.tar.gz"
      sha256 "804fd9fd7cfab165e6a4f92987c1b3abe157fb71da87083b5b78d377913abdbe"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.97/airband-0.9.97-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28b7bf03bd6712f2397262cd7b67e677daee3927f454e403b83be7b8037e7c5c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.97/airband-0.9.97-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31297dc97cf111db11ab39573127766745ac43e38c9e7287c7a4ca66a2220144"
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
