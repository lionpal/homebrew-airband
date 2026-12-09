# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.60"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.60"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e1a9a79c0f8e71633807c865f38a592a2ffbcb9d329a096be0b6ea5ee9db297d"
    sha256 cellar: :any_skip_relocation, big_sur:       "f4a4e32beb29e6f0e6f21aebf76448b4fc8aeed4cf27b5f531a767ef80823199"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e2a35cd81682d80ea75759deb55878a3a47f2986a514092b8de492034276cb07"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4612407a472964b77aa99aa1700d212451bc178b9a723624ae52c7a4163d2eaa"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.60/airband-0.9.60-aarch64-apple-darwin.tar.gz"
      sha256 "872a781bea5242839690777bc1c00c27fd5053361b1c895ccfaedca51d72b903"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.60/airband-0.9.60-x86_64-apple-darwin.tar.gz"
      sha256 "0f9aa852d87715a382f519dbb7cbc243e33dd381dff75575693d30b5667f13ea"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.60/airband-0.9.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7eef3fce467d19cba6c796383c37128595a1e5b3369de3ea6e41e34e8ca10347"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.60/airband-0.9.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97cd727e0d0a1aab1d8ea1b825333ba106b6b4ff0e2eacf856cb681a5cfe5a4d"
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
