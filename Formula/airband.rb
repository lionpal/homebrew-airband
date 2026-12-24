# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.132"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.132"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "be2a46cbed8fe75343785a4705a31abf74786e95bdf91f17b5f5bd8224b8e811"
    sha256 cellar: :any_skip_relocation, big_sur:       "c69d9e9ad7e865d8c4561b2be3df2857d04b813f03700603c087414ca6d7619c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e7923675a200f2f3578962a09726a082300d6d46149c805eb61856b7f3ce659e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "702023fe9c964228b32a7e00b534d979fc6c6e56c324462e15fc6a212762ea16"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.132/airband-0.9.132-aarch64-apple-darwin.tar.gz"
      sha256 "bacd989b111d0e31cc8c09314d400adc20f1c76d0ef35630d0fcfb96589b715b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.132/airband-0.9.132-x86_64-apple-darwin.tar.gz"
      sha256 "31739efc438ba1af846dfcc45031d4e24fea0e3bbadad2f5dc60b4ebd0332888"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.132/airband-0.9.132-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e136fa90a23b711f36ee8b7a97b54a0b122ce38a36a3ffdb6c968dbb0a472326"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.132/airband-0.9.132-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f0b0066abdebe309286e2e97b47c1f4584029e893c4088ef0869fbd4e0d5037"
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
