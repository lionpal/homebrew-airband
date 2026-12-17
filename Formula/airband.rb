# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.100"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.100"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f38140246f64f87ebcdc2605cc5658110f4f0c7891130dd996a23776fdb11c60"
    sha256 cellar: :any_skip_relocation, big_sur:       "703cca71cef079a287208cb44698a07c21c4ffecbb06eac9171f44318730a2f8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ecb070147a6c4fa995cefc4c1e3fa66c2f059eda8f433aff1edd3b408116af2e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3568c71caa6c6acd22cdee0b92af171be73ed24df8a5ee1c5ac3bdd4c5d3c23e"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.100/airband-0.9.100-aarch64-apple-darwin.tar.gz"
      sha256 "d4898b57b4f27e32848ba2a8a825b633fb31d82bd4386eb9edfcb9a017ba3ff7"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.100/airband-0.9.100-x86_64-apple-darwin.tar.gz"
      sha256 "9806644f9ceb07c04d0e0c5be69a3533030360e8977d98af80c00c277538c406"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.100/airband-0.9.100-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b5c1b72168c146a88a87fa84549aa26b87bf8ee16c6b4f3b18f488d6f46d412"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.100/airband-0.9.100-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4a8274476ca79cc9e6affcfe6c9da7eaf3fe1aa8fc6bf70c246e269a9a32fc8"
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
