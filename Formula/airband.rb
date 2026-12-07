# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.31"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.31"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "67375bc96b1f0a90529ba4e4fd09bb4808f9231829ec1f3e897453ce18fa5059"
    sha256 cellar: :any_skip_relocation, big_sur:       "3652f9d0a08e15fdc82806614fb6a07aff78de9090b56f9764ef7f94d8a6e685"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a851f86bc066570efa866dfb4a8a9760a0adbd41f6ec5b6aa7c41fa3f65313cb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "43634e0bd24cbdcef12ca697bcfb53ea53cbff4f2686a3346bb59f2fcb07ee2b"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.31/airband-0.9.31-aarch64-apple-darwin.tar.gz"
      sha256 "66e97e1d2e22aa0d945a4f029abe8c31d3b009012d3e6d0f95c8b1b2387710e9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.31/airband-0.9.31-x86_64-apple-darwin.tar.gz"
      sha256 "899d0f66e53f15150b0cb36b0a37d58974efc9a68e5ad690942a9e9b45455476"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.31/airband-0.9.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f257b19316c803e47edb2c23aa426b67990cdfd3aa53daf2a5a16e2e04d51104"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.31/airband-0.9.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4c987e03cf3c1a8d5dc7fb8450c50d22c6088addc1a60ee4f4465a93b50b7d2"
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
