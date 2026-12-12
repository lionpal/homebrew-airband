# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.90"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.90"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "074e3cfea20cfc41b4a652643300be7965b52b0bfc7ca7524a0369bd36de3422"
    sha256 cellar: :any_skip_relocation, big_sur:       "02c2a66a100844c2a337c0ee5af8415b3ce68a9ecfe31b739d89f44aae426520"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2c0c9e834b05306d1d36010fa7697c4873b3b653a4f9cc5a32572f7880061123"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "42c788938db9df203f6c19f54e04dfc2273ea94abb74bd3f797fd576f272f239"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.90/airband-0.9.90-aarch64-apple-darwin.tar.gz"
      sha256 "c4f2a876ec5e96fc518e8f4ffafc60e7aff7f223642d75de7329914cefddee08"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.90/airband-0.9.90-x86_64-apple-darwin.tar.gz"
      sha256 "a6ba50afd6d54bc10b3a1c4a52a4eae2dc54449d4696ed0f2b016ad155a1ca9f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.90/airband-0.9.90-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f411754058b411306f4894eb10f8b538c54348b826de099bbb827a5f3d1166ba"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.90/airband-0.9.90-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8849551cbca63c79bda1f9a41980b4253b94ae51ac9d6527d5ecb250ece74868"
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
