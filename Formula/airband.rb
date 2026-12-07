# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.34"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.34"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3dcf712a0abf1bf1a6c6ebe25005fee0fa7d62fb56cc36591c12979f4a6276b3"
    sha256 cellar: :any_skip_relocation, big_sur:       "8af0459960c1e7765868902ad0f3f9e69242dd97d55f314ab3a6b2f1b03d2089"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1c44520a98c336fc79ef3a3e9e73bcdb55a0db8f5852cb56960999df80a40953"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "52dfad4be09963c49cc4f3e11cb45752c88710dc67b65f70391b6eb02dae6105"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.34/airband-0.9.34-aarch64-apple-darwin.tar.gz"
      sha256 "3ab0bf84292681cc7a9d659057e1fa8b44e0ee18094792a3a2dcbdaf0563cba4"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.34/airband-0.9.34-x86_64-apple-darwin.tar.gz"
      sha256 "57016b4526be75a5d779f6a7c4219dc314bfec4431f530ea2e4b67bc5d7ef17f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.34/airband-0.9.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2777a60215dfcf8811966a5c3b669fec22a32af733890584344af9d2f142c6a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.34/airband-0.9.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cddd04a0566055ae01eb1ad342fa486d512a332ec63b995ac1f69c7d56ff5099"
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
