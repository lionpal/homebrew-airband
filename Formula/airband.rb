# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.118"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.118"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "92a5b88b71c4e59a3134355935a0ebffee31361f85a266e4a22bdad41e7dce8c"
    sha256 cellar: :any_skip_relocation, big_sur:       "95a41f92eda0b421f0e72f2a3034f21719a203bd9453c6e4c54a08893a8fbd0e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "373f35e1e95a73d130dd5b7de2cb7add3edffad284e901fc9cf1e7c686c06f0f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c8377aebf35b26f72a4cff869fe204a8381a361062dbed931161a9b14b971f4a"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.118/airband-0.9.118-aarch64-apple-darwin.tar.gz"
      sha256 "fd2f3c7cf2dc583ca88b56df67c21ec6203b65e2084d30a63b276bb8ccc1d2f3"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.118/airband-0.9.118-x86_64-apple-darwin.tar.gz"
      sha256 "80ce44a8cd7be5be4032889766bd6aa61f2cce7fe3cb89416d310e9f8d1778f4"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.118/airband-0.9.118-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d4736fb06d3b43b8e8f39cf84b89e76af48c4e3116969a320f0624b8a8a3f02"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.118/airband-0.9.118-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f4775cbe5fe920e3b61a15b509cc5daf0ef0ee49def50ecc293a22a6f1541ef"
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
