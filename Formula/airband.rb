# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.56"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.56"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f088ad2e9b9704bf3e3e2c392d2273752bbbeaed732125b2adaeb512dae9cfc9"
    sha256 cellar: :any_skip_relocation, big_sur:       "ba9cb5c20c92b7bde5284a2425623f3332b032b8b8eb14a41a96781169e9044b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f502fa7967a33e452f2e778d074f726fb9829d553026bc7a5a80c21d251828b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b7602f9346194c6f830b7843922adcd4efd3569c3b2d814581ce33175ded41cf"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.56/airband-0.9.56-aarch64-apple-darwin.tar.gz"
      sha256 "a8c2900a6c4b9eb8e6896c3d7b487e3daad19c54f8870d1f2e66207166000d3b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.56/airband-0.9.56-x86_64-apple-darwin.tar.gz"
      sha256 "1a87378f1bfde216ced946c259b7be9fa628d6a0122b252d19b326ad372e09d6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.56/airband-0.9.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43e2639613cfb2a2281581666adeecb6e4f0a9ac40199adbbd8d77428eb772e4"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.56/airband-0.9.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "133488ebdd6f5e22d93c3306dedfb88ae092c6d63ff2e40dc1e6bfd6d51119e3"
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
