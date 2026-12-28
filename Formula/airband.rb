# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.141"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.141"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "bca2851cdc137b989c9f0144482ee7de7f55f876bfbb06c7106aa1fd7d961343"
    sha256 cellar: :any_skip_relocation, big_sur:       "3fc6567d1be27ced2bda8de95dd9adbd8851ee36426e16c1d9dbadc9d030bf65"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8707a94d80b0dc7e5b105f56c0ace60679f20a16a80d60b28bb5fad1f571b384"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6e09133204b4dcc8e17bfcaf0073c2517fd248230a94f78ba67232c617a2b0b2"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.141/airband-0.9.141-aarch64-apple-darwin.tar.gz"
      sha256 "61b79064d26e2165f0bd7d649544f861d7c5b3bc4b004b2c514a8e52e58cc249"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.141/airband-0.9.141-x86_64-apple-darwin.tar.gz"
      sha256 "bac74b7e1991ae0fde09901ec239e87a42df13e5884202e5190cf227188e1e7c"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.141/airband-0.9.141-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e11fb47ffde106717aa94439f6d723d601807267c0e6b7ddbd585237ea96db8e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.141/airband-0.9.141-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a20be73c0c507e49b063dfb625b4d89e5b4bd2e518485b6a7a8ecf425fe2365d"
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
