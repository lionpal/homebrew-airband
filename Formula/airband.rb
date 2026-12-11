# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.78"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.78"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "246c6dfe98a58e88604b3430f7c1ffcaf3a4454ed8e9001b18ceb1e880ecb2dd"
    sha256 cellar: :any_skip_relocation, big_sur:       "5309dcf8c76794eda6e66259f819904a312118b1f4ea2a9370827ae3f17deb73"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2efd6146e38fd789f04a6808bf668c90d376a1d44816b09c153548e1f62be879"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d93824ca3adab9cdc7c6d4bf77b28495d892ab13207b476cef68099ff98dc558"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.78/airband-0.9.78-aarch64-apple-darwin.tar.gz"
      sha256 "dc5a33626cec060ae3bef396c34884beae62b213921b17b2d29918a51e893ae1"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.78/airband-0.9.78-x86_64-apple-darwin.tar.gz"
      sha256 "45b1c3cde2263c5fc0ec70712a6c40869b3cf29d07ffeb6250f77f2c4b5ba222"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.78/airband-0.9.78-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c7ac81e3cdaf60f86e185fde2aed09d9a5558736605c48c4103a9e92e085680"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.78/airband-0.9.78-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b46f5f089f42df24f07f22580ad72cdf5c956861aedda1ae728f7737d2fb80aa"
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
