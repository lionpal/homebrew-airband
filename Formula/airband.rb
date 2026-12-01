# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.10"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.10"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "536dbb2b66f5eff1eabf81afb41779f9f42d8eb0cddc05a6d6fb196c9265912d"
    sha256 cellar: :any_skip_relocation, big_sur:       "990132f7094824bfb7f907b7c3512334b95b1fdff270431ae945d62ee5bfe4e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "42a37657fd1880c8d3cb5ec272958ff257fce59e599ade2a027088a04e8ae942"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3ec708645887692788a057e8de76988b0931e479916591d1ab94b83b92ad7158"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.10/airband-0.9.10-aarch64-apple-darwin.tar.gz"
      sha256 "1dc9d9c06b042805ec516a5ea95b618ffe6521a176e910d90b37ecf96a1c8362"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.10/airband-0.9.10-x86_64-apple-darwin.tar.gz"
      sha256 "7761a61b1eff8541dd32b392f6d949655ec3b03c82ce9bf513b6de4ca62dff31"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.10/airband-0.9.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ba30b6c6b8b5acc069b3506a6c21a140fdb37ce3b6b83b31be8c8af4413ac4d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.10/airband-0.9.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff9b583bdddebcd3ddca39a2ffc2c937fa4ff1e37ff7c19bb7f5c1db4df09a1b"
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
