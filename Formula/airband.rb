# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.145"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.145"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8c08845a39916cdab50c8fa60c3ae1e3dc4465c60d2e840a53954f2110638a20"
    sha256 cellar: :any_skip_relocation, big_sur:       "f0bbc80406b158e59c26f97ad6d3362b66b430c8ef088ee034620c94d14d1899"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "307b7ef362c93b4e612b4b03b93373bd4eb27ef49a262fb5022c946d28e130f0"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a46be57850e9fc132075e47a542efb836bcd19ab7290cbab38e0db208c048674"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.145/airband-0.9.145-aarch64-apple-darwin.tar.gz"
      sha256 "21d7375cb3ba7c759ddbf91acb5bf0bb8176c9ddbdf696453599cef4ecb346e1"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.145/airband-0.9.145-x86_64-apple-darwin.tar.gz"
      sha256 "2207955b4f6c7324ee4f4e4137ccb4deaa7b2fec61aa7477d130e83c6520f8e6"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.145/airband-0.9.145-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3b6b6cd26b0cbd0334e8e08b47189170b01a2d19172fcaac032311582733669"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.145/airband-0.9.145-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ace7ca430e8de1b0141f5c40e3249cda682d4073f657fe9e7c036d5de57299f1"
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
