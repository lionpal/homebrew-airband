# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.25"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.25"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e882cec4f6b9358497517c004994ab18323c0826cd7d4520fdd4b503fd4d9229"
    sha256 cellar: :any_skip_relocation, big_sur:       "eaee2b7a469dc650fc412f3ef38680bc2afd7a7159f9ada62cc3d0a826562a69"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3c94fb2b9acc91588a73f5b0e23c04b132c647b12b6c0c06629bd25603fb44e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6eac203ff863264172dd07ead8a816f20b0dfe108b8e055454859e4168a4608f"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.25/airband-0.9.25-aarch64-apple-darwin.tar.gz"
      sha256 "11c6ee25b5dead72ca9c0cd0895b91a1ab380e2dce4c5e77ba16e5ec5d1f1ff8"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.25/airband-0.9.25-x86_64-apple-darwin.tar.gz"
      sha256 "ba32294122a2c78b78a4851456cfe11b900a17bd0759ce08c1dfa5dab9090afa"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.25/airband-0.9.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2ef79b13ff0d77ebf88e204ebfffd0f01f65406877170782936a63869ccb9ac"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.25/airband-0.9.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "677dd9de43af97763ebdcfa28bbed71504a7941fbbd221f069d249c96ec41d57"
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
