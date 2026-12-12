# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.88"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.88"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "11ca25e35218716d7e6e6c00ee9e68fc0f796a2fe8c5f002d74ed835730f7dc8"
    sha256 cellar: :any_skip_relocation, big_sur:       "7f6ed76f35207ca1d29dae008d825a5614d02939531802c051676baa49ff9da1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "35c3ebd71eaf20840ff1bcc50c1866946cf8edbbe13624ce3d9a5a268a3817e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "cd41cce20764ed55e54084f512b300ec5a4a3d5aac84bf9c542583f87cc07bb2"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.88/airband-0.9.88-aarch64-apple-darwin.tar.gz"
      sha256 "e03f1ca74259e3006246ed787f96a786f44c3b35c82bf2d4d2b8cef90904f02d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.88/airband-0.9.88-x86_64-apple-darwin.tar.gz"
      sha256 "74e0b170b4f0e5f6fe6e994f14dd8540842397295c6d468eed0efe184e51e630"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.88/airband-0.9.88-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "335998fcdc43d40956feb8d3584d9ec0e6046e9f3f76e307f90d6c071ee52e13"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.88/airband-0.9.88-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5be0b2a6cf660be3079992ab590e0d65540b4a4946d49e6d257f4236746e967"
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
