# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.152"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.152"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c36142ab03e88bd277e2ea0a1df78d57589969daffd7c97f8f6de561f53ed820"
    sha256 cellar: :any_skip_relocation, big_sur:       "73213a2eb9fc019f90737682cae47ad8bc8765acab9f34ec4cb2e83e29586f5b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "43b69267ad21a7d31b854ca85ae24b38ed616fefe42ec36de414bf79ab7e55ba"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2e0a08c50f28336124e5cc3250206909a79fc2668058bdfa4d179903e5304fb8"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.152/airband-0.9.152-aarch64-apple-darwin.tar.gz"
      sha256 "3c00f994f778dbcf498b48e3937c635c28da3a323c498bd377dc60347a71e2e1"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.152/airband-0.9.152-x86_64-apple-darwin.tar.gz"
      sha256 "ea7ba5bc14caba3629162ff4af5c01154ec7928d38ebdc7776db0364f658e422"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.152/airband-0.9.152-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2c5d0fe5a761b6685c32bb7db40d5e97b6bbd99e1dfdf2c77bd8eb9bc3d0dbe"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.152/airband-0.9.152-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e0ff4ab20f532ac1311bd196deb60aaf482826f49c7a070d076124010bd66f1"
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
