# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.120"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.120"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "eda83791889fdbee81cb7825950a5b50185ceb70c86d4f2a11c2304c74e540fa"
    sha256 cellar: :any_skip_relocation, big_sur:       "4426d174c5b5e8c045d70c1e2686fb0e464c9147db496ad3c03458705d9de33d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "91ab0d3fa8e5c2dbb4dabc64be304363d4394985bb5036f060f22c1d2b731214"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "10f2a1343ce06fc10b1d07d13b9398c43878213f1f869bce173561edc676f12f"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.120/airband-0.9.120-aarch64-apple-darwin.tar.gz"
      sha256 "95f358aa0353951b1e53b863c080acb6b6f7d395d93cbf4eafc0aa3a8d61cf17"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.120/airband-0.9.120-x86_64-apple-darwin.tar.gz"
      sha256 "e8174b4a3e56c05f2aee0988e52ad09e812d538bb033b2759faa6c8c1fbbacd6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.120/airband-0.9.120-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31702d30f1aba31588793c80c389e91a496bb30c2cf742793fd6f1459af4c331"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.120/airband-0.9.120-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c9f86dee6746bc1d6432f4b6f12dc7499a0f100b373b733a445b4e5b9cfe2d4"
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
