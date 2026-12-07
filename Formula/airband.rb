# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.33"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.33"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4c62dd99fce5dc3250e25c6e146b8de6a3473ad3cc9a3e2411cefaece311e3d2"
    sha256 cellar: :any_skip_relocation, big_sur:       "639e75b76a80ee66a5e35e127c603683187ccb32dc5ef27c8cfa55f859506f42"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a9aad8041b896f4a233435822056c4d24e21b33c52449d166a52e6ad3c0de159"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9e48c9e2f2ae694731f95f0f4ec7e80010f8327fb29ae1bf14f0a87cfbab1f61"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.33/airband-0.9.33-aarch64-apple-darwin.tar.gz"
      sha256 "440b6c8ab19c60e4c5a3952bc8af2faa747ff75aebb7cbb6494b046bd6370976"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.33/airband-0.9.33-x86_64-apple-darwin.tar.gz"
      sha256 "d0af771aaa3c520097b4e51f11488f6e09dd0f5aeeaead04d81d552c3a834994"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.33/airband-0.9.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a419f6c115b0ea972a1959f054c82597f684d58e6e18672b8760cb34e4db2ad2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.33/airband-0.9.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa9fea091f80bc66427e373a54a9e5b211db66c0317a848549bdf25a89a63b7b"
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
