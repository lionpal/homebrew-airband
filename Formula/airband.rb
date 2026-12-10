# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.73"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.73"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6ebcc3f581ad9c2e130629f20324b0cf150bd99dbb22ac38100a5c49e8f60b5d"
    sha256 cellar: :any_skip_relocation, big_sur:       "5a72524e82ec2bbd78bf5f6e40a887f840647726bf88f9104dbbe3f24df73946"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "67a4c66782a4ce12bba1c7edd879058b9fbda4fc163654ccb88d89b64ce39d9e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1739518e946ccbebede644b5b74d94b24a45c569a8de45f47313c511a4b85e8c"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.73/airband-0.9.73-aarch64-apple-darwin.tar.gz"
      sha256 "0d4c301c59de9cbea0382124cc249769478c2d008dbaf7dedc87d3bd1d149c1a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.73/airband-0.9.73-x86_64-apple-darwin.tar.gz"
      sha256 "798f1a7ebf3f3a1d8be342484cae81e591370afd8991fe6830707fd387952ba5"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.73/airband-0.9.73-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce79ed09b54135a4163b1878a2c6d5c24b89e748324c4e4bea73e48890d58c57"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.73/airband-0.9.73-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe27eb4660aeff6114f2b8a404121490db093a1f474b34ce3ca16b5b5797c1be"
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
