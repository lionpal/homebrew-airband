# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.104"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.104"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fc942503d919ed91e17710bd33dca6882f7e2d4fe4d51ccf0f71ec9846ca8fd2"
    sha256 cellar: :any_skip_relocation, big_sur:       "b3aa757ee8ee739d5f501f0086e4213a9f376ebea548ba49f6b92e48309cb5af"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "04514f9bacf73d73787d491acb9cfd036dd2ce696dd964f776b2c8c887cc6b3f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c8e69a2311783a99208f040370c190046462ce50083a0a3d9bb460d120bd1023"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.104/airband-0.9.104-aarch64-apple-darwin.tar.gz"
      sha256 "e7af383f6a20d8c0ae6ae6cfd3c56610b411d66c6d4485e80d82342c7eb84d6c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.104/airband-0.9.104-x86_64-apple-darwin.tar.gz"
      sha256 "3cc8370d2099e997653b72151281c1a184027ecccab9e104da54b89bb30a990c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.104/airband-0.9.104-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b89dffa979ab0045fefaa87a18cb6a8dd197c67452af16035f83a73804d9232e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.104/airband-0.9.104-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4761b02ffbe561f65c952fc7a50f1384fe12322f7284a343097dd0a5e007db80"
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
