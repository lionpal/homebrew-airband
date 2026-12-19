# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.112"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.112"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e7158b0d9e23551587f2dbf4f8039ec0e0cf9b51f039dda9e099131fb1436b4f"
    sha256 cellar: :any_skip_relocation, big_sur:       "ca44ad12c1ca56a2872490980efdf91d29059863da333101d5faacc2da4b0627"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f5f3bbdd3a7187f6df94b4b1c9c0936e4c61c3261a90f42606d2a1987cebfaa2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bfca41ab1c834c87bf5c23523c34722c552a12bfbd0e290c45b1e646ea3aa585"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.112/airband-0.9.112-aarch64-apple-darwin.tar.gz"
      sha256 "8878904780bcc8f7e813f1a31037bf376302ffea5e1aeeaaf1c6f0e0fed61925"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.112/airband-0.9.112-x86_64-apple-darwin.tar.gz"
      sha256 "cba15d0ff1b0f8cc1f603137df4e8ecdfb4ee83eff58b1112783ea1d99ca9105"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.112/airband-0.9.112-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e274aae5410fa19a6534ed172882f9922a78fa5dc23af78065ca9bb1fb01a93"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.112/airband-0.9.112-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84be6e245c18faa82d35740e73f28738eec1995d0193509b61ecdaedbccd3faa"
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
