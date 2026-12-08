# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.47"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.47"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "88c6e11402e67bff7f14d0fc4362dec8262165424c71b3bc42a2547c93f9077c"
    sha256 cellar: :any_skip_relocation, big_sur:       "905c3a7d2bca0e512cd870eaebffc5897826112e3ef01d9c803c58901ebe7307"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d4a77ba165e1ac02a76b37c5e7a8f11ede842600f391979f4a571e409ee3f574"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a524700bbb31312e2b621ae978dc8db3cfbc5c79f985531fa3989bd5e6649616"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.47/airband-0.9.47-aarch64-apple-darwin.tar.gz"
      sha256 "049a938e626c6442eaa493ff9e23badf9b531927bb9cab3b5af1833d5f779c9a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.47/airband-0.9.47-x86_64-apple-darwin.tar.gz"
      sha256 "ae1a36e1a5d26c9048a60a59bdff363c6a2fb225db1aab47af2762134b057b92"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.47/airband-0.9.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6cd8a608c5257af80abb46d5f58d13ee89f797adcd4a64e075557a60e559627"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.47/airband-0.9.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c133aa885799b5be13e932259f5187911059c9883937eadd901c935b64c48aa"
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
