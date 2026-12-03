# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.15"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.15"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e2e4ab9989e67a39ed9d957ed0de95c1982a8efd17e7cc0de6444cfcdb8588b4"
    sha256 cellar: :any_skip_relocation, big_sur:       "b6eae43b06c48431f3ad247fb6a9a60e45577587f00bd82e31f444b48dcadaad"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "98fc78944e03a9f05c10194ada0edea525c2fb913d711784538f39f23ab4f56a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "cac719572dc4dfed4137b5eab08b437de370d94cd351e48588a11dc16195a652"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.15/airband-0.9.15-aarch64-apple-darwin.tar.gz"
      sha256 "4cc42c5c4e5e3f6941df4a6d7116ce09912cdf184204f3ae4039601bbd1535f2"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.15/airband-0.9.15-x86_64-apple-darwin.tar.gz"
      sha256 "88b29316b18aed360a76d6a4b0f30ae3afd4493cfeb35916cced341af291bbe4"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.15/airband-0.9.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47b4565ee7d6b4a2d97cc6b0fdde689ed36e368b0f5f496b2ffe949ea71049b0"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.15/airband-0.9.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9001f26ecfcc3ad6dc9c7693de95b1c507d19ba5b78d34647cf8a3628b51167c"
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
