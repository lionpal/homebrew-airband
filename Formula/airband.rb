# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.103"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.103"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "31770bc80c4b438738fa965b669efb1780fcd05301ef1e58c5949fb5c58396bc"
    sha256 cellar: :any_skip_relocation, big_sur:       "756dc454476ea8e03912864f847777900adb4ed4ede285b0fcaf16855370bece"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "90d16c7bbb5613126409a428c8b830d4e99d58168cc06fc9717a1cfec577b51a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "df21493ef3013cf850578ae834b54105fbdf601ec66666b8cae668979b99f414"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.103/airband-0.9.103-aarch64-apple-darwin.tar.gz"
      sha256 "c55a66b574d61ad71ec43aac475d1e6cb4f17b2c86ee9ad8a6d67ad359740c90"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.103/airband-0.9.103-x86_64-apple-darwin.tar.gz"
      sha256 "92cb09df2307551a86de6164945cda37da2eaf5b363a028aa1976c388fcccf6d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.103/airband-0.9.103-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eab528d43836105deef454b6747edb22a30b5e70b41500ed866fd74f808df953"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.103/airband-0.9.103-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15d0163d1d4ff072a3fa18a148f27c0c834c69114d5a11d48c9b94ce59eaadde"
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
