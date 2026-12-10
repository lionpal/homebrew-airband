# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.68"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.68"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "997441cdcb3c970de66f5198b41497e3e35a5091356eb4ab8e56b0c26bf924b7"
    sha256 cellar: :any_skip_relocation, big_sur:       "c0ad3f548372b6d8dbdb3b596928a5ab8a823aff733e01baeca80ac5a602140f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "345e396b5df6d8413f1340748e3ad04673e49818b7a77b35880e277fc6bb42ab"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "33bcbf7e92c3082901d895224b77c22648fa4daa44a6fa7db4fde6006a3e3423"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.68/airband-0.9.68-aarch64-apple-darwin.tar.gz"
      sha256 "53c320996024fb97ddd15c4b2808b3b01036cc756a6aaa6b7caffa0daf6f9f12"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.68/airband-0.9.68-x86_64-apple-darwin.tar.gz"
      sha256 "fb78cb7ad990247758dd8fe807481a3e24ec71464cbe07ff78c0a263a6bbf3d4"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.68/airband-0.9.68-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ceb49a1aa007061b81d5cd8d0fdf0baa743f040ed251e67b27a3c3479441df0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.68/airband-0.9.68-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fb1ef6bec7925f86220f7f1c587a2a945d85069a519813606783f04ef254c8c"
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
