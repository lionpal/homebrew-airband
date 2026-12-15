# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.93"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.93"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2410a249130e4713c6066d85e041bc7c5f879551739c6dd26ea211ef83ef8574"
    sha256 cellar: :any_skip_relocation, big_sur:       "80a594f242cf7a94dcf857d8308666b2546cc5ab2849e81c5b75f712ae21617d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9c8b5e14e0a3ef6fa8c484d363cfeaa1d1aa22ff3ed5ae0a417087c756a00556"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7fe9dc8cf0e1da77ff6ee2c996232c76fbf3d458d9bfce478983a0d35747b9fc"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.93/airband-0.9.93-aarch64-apple-darwin.tar.gz"
      sha256 "d200c27be40cf72be0d24d0ed8eac561a369cf233ff39e9c3fa94b9dd848535c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.93/airband-0.9.93-x86_64-apple-darwin.tar.gz"
      sha256 "ddfb0ec43829b89dee63cfd01293edc9444d71c07b7e806f92ae8c58fda1e2a5"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.93/airband-0.9.93-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78d53ae5e1a9425e4d6b9b8e4c9e21e5a39b2dc3884abaa3e4dd360ffa7f1b1c"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.93/airband-0.9.93-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e81a66367fb630344ca03d3ff71036b39446cf0e9732d359161879361f735faa"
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
