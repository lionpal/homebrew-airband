# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.105"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.105"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8a5b55e284a0ee2710f62c487bce707375d9ec1631935b5581886be7295eb657"
    sha256 cellar: :any_skip_relocation, big_sur:       "284f915883f9112897341f2f85ea5803d3a29ae5fd6a65f87a7715f6bca75602"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "60c889aa189877a95bbd082f892b30fa63bbf17665b136c81b376fdb18d6d353"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "87b0be9d7898d8d641ccc3f194670200bee39884b882903f333e12080076b723"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.105/airband-0.9.105-aarch64-apple-darwin.tar.gz"
      sha256 "a3990bf207627f4a7bc934fdd159f69c91d21d1c8078cc24e8a940c5a7a12887"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.105/airband-0.9.105-x86_64-apple-darwin.tar.gz"
      sha256 "2a37079013506a6d86625cdb40f4ac0a1f3d1fe0658df21ec1c8a3f946b41bf6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.105/airband-0.9.105-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51310b06837abaed55348f2dc074f65cb68a54c6710b61ed7acab4e1fe742c2f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.105/airband-0.9.105-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0043bcd0b201664032fe9f04bc6a8686a7c9a2c327d209bb9a0b4b25c0a37a1b"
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
