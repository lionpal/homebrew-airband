# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.44"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.44"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "07c6c4f032b5cece5a181f69af6c6a739a5d0a46b139c58848b1843316eac1c8"
    sha256 cellar: :any_skip_relocation, big_sur:       "4526656854098fae8fb0e6631794982c51d9620988a6ee5cb3d2900e4e195ab2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "27a3a80b957a48c889065a8047ee22303ce1d72cafd2fc9afdaa52a34dd48666"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ba20b6a701dd55488ae48634eac164b2a1f48db5ec83c41b76c3525af5ec65a1"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.44/airband-0.9.44-aarch64-apple-darwin.tar.gz"
      sha256 "5453f5db6e6ec1bc3942e8f37640da6fd152257cfd00a7365137232ab9cc4833"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.44/airband-0.9.44-x86_64-apple-darwin.tar.gz"
      sha256 "1f590c4402c9c09f01f936c0c1c81185154fd997d957d8bde739b1bf56fe2a55"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.44/airband-0.9.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71f189c3b3b7669c399d7a5bec035e7857326deb2e2d42419a2f5d94dc91479e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.44/airband-0.9.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdbf539f5cff6360f5d637a933da449203a075d1f82322bde78b26db8361465f"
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
