# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.146"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.146"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6e0f15b167faf24f7197d1758f78a082dce4cdfb6e90785c8b2d47aa0774f2c4"
    sha256 cellar: :any_skip_relocation, big_sur:       "24423760b77ec8a8d8151a02275410604df28aa21472d2e99ff97e193b965b3e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "df64e22e3e5e9aad6d9e52123f3a72e87cbf43c71a5ab7e24b5b547b29adf558"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fb1be14ad22e21a3157eae2bbf7d9716cc6a81dec43b9e281b72fb88fa205289"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.146/airband-0.9.146-aarch64-apple-darwin.tar.gz"
      sha256 "3de873f1cc90949de510f1155bf570b680e0ba9f11bd780e0ddf7ca4f264efff"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.146/airband-0.9.146-x86_64-apple-darwin.tar.gz"
      sha256 "ddeed532d81c4eb8c1e441760c3aa264a8410e02921793635beaac99df135b68"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.146/airband-0.9.146-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fe7cc3fea1838864692cf3d06b30ad0e2c0e20b854efff14bb562fe7e354b15"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.146/airband-0.9.146-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0bd42cb5e3c9a00dfe9bc52facb2f93d200549af2bd9d1b7062bfee2318d739e"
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
