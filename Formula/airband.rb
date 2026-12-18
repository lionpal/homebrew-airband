# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.107"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.107"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2f701ff5bb38758615add8722b88714eb07e13490009fcd7bd0ca02f9659b442"
    sha256 cellar: :any_skip_relocation, big_sur:       "8a5fe51a9aff77f9ec0284494f9c01207928946c5ab13a562e6be34362d1dd4d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b31d530c984798ebdddf4e28e33a6254ff01f7b8185c2344ffd51c74aff72370"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bac83ef14d12a129c7715e7ee725b774d9fb488a8ad9978b72a0739ea53e229a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.107/airband-0.9.107-aarch64-apple-darwin.tar.gz"
      sha256 "36e0f82597d565d17b8244b211d2dfd830ed0be392bcc66982efd002dfcb553c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.107/airband-0.9.107-x86_64-apple-darwin.tar.gz"
      sha256 "96705bd66852f30627abdc36ed194378392381fd8b1aedd3dd2638981573a4c7"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.107/airband-0.9.107-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47d4afd9a347bbd4350784880c9911e6919319f0f5e7859e8bbdefcb9102923f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.107/airband-0.9.107-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "584a396fe7590cdb3ce2fed8392b9fb64fadcbad7ffc3b1e02d6c54dc50efbfc"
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
