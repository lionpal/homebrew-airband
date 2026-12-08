# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.52"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.52"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "535b75a107be2ece45689017cc82f3952eebfaf40165c6de3d4c37a8ef625be4"
    sha256 cellar: :any_skip_relocation, big_sur:       "7ee1bf1b4214edf22d21096044184723c157db461bbbd5dd0ea57acbc60f02fe"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b4357ef76529d9b864af79c2a22b720c55f83b342fa59151821d3ae7a10b2239"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2780edf58406228f3b2a699e08e39b580295c4b62cb6d39c668e9d1eafb68506"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.52/airband-0.9.52-aarch64-apple-darwin.tar.gz"
      sha256 "17b348f59a2819f7049921d36075550df54c5171f2d5da6bb86c8b7a5e1dc035"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.52/airband-0.9.52-x86_64-apple-darwin.tar.gz"
      sha256 "08c992f00dc046df7911b797bce91d1ae8b378bd92ad7a96c69620dec4afe7fb"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.52/airband-0.9.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "865de92c0dab895096de201cb6745f8bb1c4b1a29ffc5eac64e1da158a1f9047"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.52/airband-0.9.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a19d727220bcbe4d0f9d107e02be57cb6fa6c77bb0202d90463ef10f371d6d4"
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
