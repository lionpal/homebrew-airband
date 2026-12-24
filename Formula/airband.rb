# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.130"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.130"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e04e5756c11c7f34e40a7241096207e8cae47f968fe75b0abd185dff5494f3ff"
    sha256 cellar: :any_skip_relocation, big_sur:       "8f1127757393ce6981a866760bc5deed1e7004de6a5a982a9cab718813518b3f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4be8df06a7848c88edcbec1738af0676394e541719ab40eeed67fb06e2efddda"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c73298349d336e5fc345f1f583164a45ae4cb05a5c16fc1887874053a4afc1df"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.130/airband-0.9.130-aarch64-apple-darwin.tar.gz"
      sha256 "f19b1d135f0a8ca09010b9a25f21de5c7a98dc95262264fa4a2f47036ce9fdcc"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.130/airband-0.9.130-x86_64-apple-darwin.tar.gz"
      sha256 "853f9d3e7305338cdeb47bd28f7330c908d668bb3bdc91d6fc63dbc10954d755"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.130/airband-0.9.130-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6daa334b33f1fad9a723cf98b7272b07ea339dab59400ef45a066a181631092"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.130/airband-0.9.130-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "90b4f4170a2ba8b29fdcd4a2bcf5f4c3a46f7638b8653dbacb2ccfce649b2541"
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
