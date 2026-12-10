# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.66"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.66"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2d107c640e38ee53e260eb2083cc40f3e28747e6316e307d4822ac23942ece74"
    sha256 cellar: :any_skip_relocation, big_sur:       "3eaa58b02fa07e3dc1e9d387820117297d1d0527247de3fbd652fad75a5dcb29"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cd6cf8a9968d15a4c705a4a7e86298c7cb7e11bc1dc04f51560ec65cfce17649"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f7a4f56e06190f5c31c22f27754bd7b8e7da80c4451ff5a14edcc6ba2da06e26"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.66/airband-0.9.66-aarch64-apple-darwin.tar.gz"
      sha256 "4e64e5c46ebce59696b2f359ad20c2701c7d937a623a2dfadd21c92a374e6c2f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.66/airband-0.9.66-x86_64-apple-darwin.tar.gz"
      sha256 "7616b160ec884ddea656e2349b85c8cbd5a3a9b650da3634b920a10122390765"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.66/airband-0.9.66-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "876cea68a6a8e848c012c36640c0827fe69c9652d792181d4f5c4f191ca84959"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.66/airband-0.9.66-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f8c41821b1574ab21a2c89b38ee762c943c591de80599d0a81d6cb3b6ba0336f"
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
