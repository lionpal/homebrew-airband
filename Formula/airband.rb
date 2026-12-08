# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.42"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.42"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fb98b4032c5931fb4a114a84f5828f1a06ad7d39507bf5957161b0789a4bf5fd"
    sha256 cellar: :any_skip_relocation, big_sur:       "85a0c468f4c290cb3e79c8a320dd113e44cb196a80bc62d61a15a90fcb4d7781"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cc7a7b45878c3fd37956902ab6d96eaa2165704eb2783f082fc8e015078e5536"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2af614d4160fcd8c9e06e817ba447eac26d6209012a2406dce4c508f4433783a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.42/airband-0.9.42-aarch64-apple-darwin.tar.gz"
      sha256 "a6c236d671fd4a9c839f798521804683e87883befb45f3f74b5ec919f29da9ee"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.42/airband-0.9.42-x86_64-apple-darwin.tar.gz"
      sha256 "3f1b1151aadc0a8186dc543be69c226d0f5038c3c017a9265a06f378b62828f5"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.42/airband-0.9.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20eda6365b39424be268d630c22c809b0a4eb0e7a4b52747453783b08a071309"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.42/airband-0.9.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e356cba65e650928ebd98f53de464e953e2e49f201b256da8620c29ae20ca89c"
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
