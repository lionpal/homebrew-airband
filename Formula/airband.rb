# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.138"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.138"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6a6cb128ce5d5f219001b44d3863261be9a7fe0837f805ce35bf48a99f37f1c3"
    sha256 cellar: :any_skip_relocation, big_sur:       "d9791f71a3f4e0358777bff8ecaf6620e792f0ac8992e2d7ab6bd3400d9dbb27"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a614a86c5b8bf1529765a236bd401ecedca48684efbeb812a22c6c051dd42fbe"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6802bfb45b8d3d090de786774a55eadf935dbf63a3e93782c63f5d4195631d6d"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.138/airband-0.9.138-aarch64-apple-darwin.tar.gz"
      sha256 "7694084075b6fe13e1d244e44680b6aa5bd5f290842ff7d2b50b2c489431eaff"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.138/airband-0.9.138-x86_64-apple-darwin.tar.gz"
      sha256 "4b13d94231e636115811577eced90d521169c2aa89ade3cec7fba02568ddc973"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.138/airband-0.9.138-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c97ce2330f3a8664acc77e70a9e62a0d3959d76a2a94ac02b2c396b348a1234"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.138/airband-0.9.138-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "007a3698975b54ecdcbf9fa6e605363e7d3c0fb92ca3500f7ad0e4f2b8d19d82"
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
