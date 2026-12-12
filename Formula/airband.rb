# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.81"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.81"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "55169ddb4ff1606d3c2afcfb1bafbdddbed6d1f2644b430e46713a94871e95aa"
    sha256 cellar: :any_skip_relocation, big_sur:       "7cb104211005926680bdb473e8ccc89178bd8b92026adc0830f45b7d852a3c6c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "03151787edc3c1b7bda1e948f45062c55603e7c70b392ff5f0b5449d6ac0f4b7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5b11636a54d12b0172c56c37e0e348d71322182e7da7a91b19bd6248cad7b3c3"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.81/airband-0.9.81-aarch64-apple-darwin.tar.gz"
      sha256 "b85ad2598552760f383597da8f377e3f72d60eeb988d5f8158a559f701ab8422"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.81/airband-0.9.81-x86_64-apple-darwin.tar.gz"
      sha256 "00465947a18a7dbe04c1b15faa948f1d09d2ba24445239e6e620d56fb7b11ac3"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.81/airband-0.9.81-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5131e2376f1bec9a5ef248a9e065bce8f710c218c53d6cafe6abec032e00155d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.81/airband-0.9.81-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9abb87f497aaf3fcf3c2c0a86f0493cf9026e89d9bec092950c8d89269b3e63b"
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
