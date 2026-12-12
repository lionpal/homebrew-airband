# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.82"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.82"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "783201f4db0de89c0d66ecf2b8a64781c2f85a19bcbab4fcc754095073340b9f"
    sha256 cellar: :any_skip_relocation, big_sur:       "71bbc6f89b38c8bd3907fd4b1ce99ca0e9e3313609c6065a4d8e4a0330a2e327"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6e0cb948888a3676c7e35f9a40206ad806d1cea253388712ddb543d16609dcb7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "675b491994c71a387f3dfb6b5c4dfb59a220094451b223288bb488c7ab477b59"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.82/airband-0.9.82-aarch64-apple-darwin.tar.gz"
      sha256 "58577685b640d405bf0676c5176d89f51c64d28e8f7e42db7f3b81aab6a2d2b5"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.82/airband-0.9.82-x86_64-apple-darwin.tar.gz"
      sha256 "d8eae5b09119e599a2129133c970a195c65aebe919f717c3343016c48c8b38d9"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.82/airband-0.9.82-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1ade768e326016b28c451976bd274f34bc6c8594272a0f4ec70e7cf8757c041"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.82/airband-0.9.82-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19e27b5e1278f24599d78a71d058d00a4f18fb79d5a61002308aaa4cef0f304b"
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
