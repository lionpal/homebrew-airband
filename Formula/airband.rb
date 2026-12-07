# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.35"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.35"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "756652994268c538ff5bd7af6f9eab3473d923504e6b36ac820acae75331dd34"
    sha256 cellar: :any_skip_relocation, big_sur:       "6b8c7f216e50873f11a1e2b028a57d84d56aafc76093420f57680463b6c6e0ea"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "be4bc07777b87f8725e3aceeff2bf48006b7cc02cb9963da5c3659a1cf89d0db"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "93c5d739714d60774aff8c3ccedd274460ec99a0f8059d5c07d7c6fbe60078fb"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.35/airband-0.9.35-aarch64-apple-darwin.tar.gz"
      sha256 "c9edd4b73128894dc2166c06b46293736f6f37d0438a9ac8d729cbb460ef3cce"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.35/airband-0.9.35-x86_64-apple-darwin.tar.gz"
      sha256 "11281327d9b235dc1ec03c0400462aa878ab56cd3b12ab00032dd202d973750d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.35/airband-0.9.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e68b5cfbae707582b3f3686fb4bf04e0ede635ca137120c3ac26774f4674bac"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.35/airband-0.9.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f14f4243253d1a835c628f45ba480440d636742a15da2850b6b50e6976353816"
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
