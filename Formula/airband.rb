# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.144"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.144"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "16c9ea34c5fcd5ae60e4f26b738fac7e6c35b7321966f5910dbc74ef5d807f79"
    sha256 cellar: :any_skip_relocation, big_sur:       "7026d65af675d3abca679cccf50488b746a0515d9f1570da2f0bae397e4c45d5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "94d12f6776b5db8621da1c153e5dde78839d37795233346ade19d0ef6a347fea"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "39ec4ca4ed633d68102f8aed27482aadad19038b98feb7833c478275bc2fce13"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.144/airband-0.9.144-aarch64-apple-darwin.tar.gz"
      sha256 "a97efe7d1158b281c19bd2d36e30314617cc7a755c98126c3fd0ea73d256df7e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.144/airband-0.9.144-x86_64-apple-darwin.tar.gz"
      sha256 "1afc738a96273a334f44625a8e3c5dfc5a8cf8172db58b70f84ea31f23ff0526"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.144/airband-0.9.144-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba6c0b2e7648ce1ae88bd4e22563dc69b079c901afab26ed51bd7f6573165362"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.144/airband-0.9.144-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34b89e804af3653741bd0e8868abca6b132fa6287fd784fac09b765c46ba0947"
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
