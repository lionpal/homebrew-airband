# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.12"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.12"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "eee7093a22a6ca29cdea049c7c148abcc4dc764ecbad265c9591daceec6cf2b2"
    sha256 cellar: :any_skip_relocation, big_sur:       "c62c275e65ae84c086cf25b718172a6c1055f922479ec5cf021e951dba3b6402"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5e0f4cc9ac8cd547f905136662a1b62515019297bcb04c327c3d398a46fd82d6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "13eeb257b3213e9d887ed1cc507e84e45a2a050249dd8d06a54f0bf97089da32"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.12/airband-0.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "a61fb1e994286cf32b8ef391887d1c56a9badae5520648b9b5fb9e8e4f6ba59f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.12/airband-0.9.12-x86_64-apple-darwin.tar.gz"
      sha256 "b713fdb2321e89efe986e15679ecb159768ef2dc85eb6e8614bc417df0bcae9f"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.12/airband-0.9.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0431e136d77ecd5944e2d4bc1af6b2e8787ab7fec2e2a2abd0ecb3148e39eb8f"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.12/airband-0.9.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aac571582a382003f760530e5f38282df37f5bb452308b20c1bf7124e326d0f2"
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
