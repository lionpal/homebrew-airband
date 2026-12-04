# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.23"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.23"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "56b56b94616c3643f633acb0aa55632cdcf53faaa4a0c59e4709027208243fab"
    sha256 cellar: :any_skip_relocation, big_sur:       "8b19d744d77277181cd308f86d74fd5da1d35191987d8a3e4de2b95d6b2e3c02"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "57e715178d3e6d0ea3b21e53c971e81d16c1ea22ff550dfc86a6c937db2bdf25"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "77773df5f6b9e4c38d05617037da7369de33363ca1a4be9f3b7b51cc648a2cb5"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.23/airband-0.9.23-aarch64-apple-darwin.tar.gz"
      sha256 "8a5cc1f6525ce873a631d8c0beffdc2162d9002dc207b75d609ed385445265b9"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.23/airband-0.9.23-x86_64-apple-darwin.tar.gz"
      sha256 "78a5a0128c8e05e7eaf1c5bbc525fea36b43e26fa2d211488b576bc5e243b72c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.23/airband-0.9.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26ce9d96b0f2ee75b585fd8148576af35b42c801f923f4aba1971a262b0807b7"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.23/airband-0.9.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ca410274d859a1ecae191f5282642d2fcca0c50ff5bfbb8cca4dbbe3d4b074b"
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
