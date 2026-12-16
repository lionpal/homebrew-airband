# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.99"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.99"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d064695aad1f178481fce33968710214178cf15dfed6b46760c9eda9daf88cf8"
    sha256 cellar: :any_skip_relocation, big_sur:       "c5f6729e76e62e489780fda3d45ea3a5958a13889e52311af8327c5f19042ca8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "da8cb19e37b1acb3ed0fcc049627009fc86cb9457a120ca324408ce9da39e0cf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "20d9e4daf2e9caf34693c08105937e7c46db4f78744b44e01b9f478bdedfffb9"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.99/airband-0.9.99-aarch64-apple-darwin.tar.gz"
      sha256 "6789756685327fcbc652e3e3fd9f9d7507fea253dfa76a05876d06751188a38d"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.99/airband-0.9.99-x86_64-apple-darwin.tar.gz"
      sha256 "e70702bfa6732f6c47bd670f008263861d50d63c38a9ad57298529d441e2913d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.99/airband-0.9.99-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bb0f242b621230e4c9630da1d3ae730015ab75247f5cf7924b855112a0b6d2b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.99/airband-0.9.99-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "593d93841b8d99d8004df76c87a5ffff2f0e8738e12f17da00361408e13f6148"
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
