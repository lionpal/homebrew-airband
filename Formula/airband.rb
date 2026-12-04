# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.17"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.17"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "9c7e17c40ba2e4df1538d7cb974c6c66909a38e4de2942b0aaba91c0ab298e88"
    sha256 cellar: :any_skip_relocation, big_sur:       "df2b69d4a136ca9398f6277182a613f3d93f1bb2d01234d6bbd0963bd6cade10"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ede4e30a78c6f0dc0b79249636c0b0728472d8ee0a4dd22b40d7d816299d260e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6ab1bd7d6318f76e154227bd824cdfa2b3c76e87c03c4fbe834815ded0fcd725"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.17/airband-0.9.17-aarch64-apple-darwin.tar.gz"
      sha256 "796cb01a741fd1bad625f4a2b3a1668328c592ca17c0b60bd57870a02e83e593"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.17/airband-0.9.17-x86_64-apple-darwin.tar.gz"
      sha256 "735f192b6554e0a4acc40e48ceb3997bf466a1fd157dc4499e4ca06cfa0fc6ed"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.17/airband-0.9.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3251e7d773d8e9489f92f29af89a160044fb142f7f6ff81b7e13532133fb030"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.17/airband-0.9.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7186b4177d59c658df1447671cffa67954cbe370c5942e682947e8003fe285e1"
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
