# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.148"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.148"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "393d7f233a9b9eef9ad6efb147019956c50ba070bf5a31fd5a73068b3b7afa8e"
    sha256 cellar: :any_skip_relocation, big_sur:       "fc5eb64a85cbd90d3539cb621b032b7f153d9d147b97f2bfa5c52be71b798587"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a14fd38255e83a68bd2a5dc3391578cca881632d41082977ab7c2bde4382ac5b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "131080763b9ae3ad7e007f3d15192cd9796ddbd37138cb918c879b30b54148ee"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.148/airband-0.9.148-aarch64-apple-darwin.tar.gz"
      sha256 "780fe91d78f7c843c8ecc96739bedbe6bb586f10641c5e3076fc15dfe6159932"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.148/airband-0.9.148-x86_64-apple-darwin.tar.gz"
      sha256 "f89b5dc26f6c6a1b4a2bf9e2a08dddd9769c80bf945db32e42edb7334173d937"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.148/airband-0.9.148-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "443ada58a1651f47fc88bd259f4b8699d44f5636baea9a77d7f53c73b328e62e"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.148/airband-0.9.148-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4424144226ea51924b35a99c0711a9c46d00a14fc21fe41316892bd8795de6dd"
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
