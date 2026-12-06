# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.27"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.27"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2071e48723b0bccdc50b7dbe21f4c7eada34cb6c62a3afbd93d7c22722ca579f"
    sha256 cellar: :any_skip_relocation, big_sur:       "582e78ad63dcfb9a3c3b35e30ce933510c4529af58d1f2291da83f169cac37e3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3585fef14c0368696ee36d0e018622d67231fe7bd8590c5a44ed0ec98ee6a9d6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b6eb84fba838e5c7e44fed37c2bc78d1fe43562d51a706d8e57b3f2f3c569796"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.27/airband-0.9.27-aarch64-apple-darwin.tar.gz"
      sha256 "5760c743d488028bbb380b7dc27cd43f3ea7456e69e5106c720e490f1c44d18c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.27/airband-0.9.27-x86_64-apple-darwin.tar.gz"
      sha256 "0ae076f582db98610ad1042172bafed4fee6931841f7b3b2fe1037425af5490c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.27/airband-0.9.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b27da85fcd513d4b4ce4cee8df43462b0f80324e1f67d2d423880d0f7dfb08ab"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.27/airband-0.9.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fed611634200030fb952062c362c03565072229c78ecd189726753459269431c"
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
