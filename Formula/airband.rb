# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.110"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.110"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "466782b2f5bf29f1a2a731dced613bee707833837303425d9255740261d48232"
    sha256 cellar: :any_skip_relocation, big_sur:       "506293268ffe79a32a5e7b2e21bb686d7c25f35032c65f38369e05a404dc97c4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a9003d00e7dbffd1ae1d48649506089562dba28b509fa746e82d6744995b2013"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4680d8e30cba3feb44249a41e10a377e7b36669d727252c948535ea16b084a77"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.110/airband-0.9.110-aarch64-apple-darwin.tar.gz"
      sha256 "d767c5319da8b23586b649da78e7f0ce9faff7b55371d554891c006008b1a05b"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.110/airband-0.9.110-x86_64-apple-darwin.tar.gz"
      sha256 "986b4e5333543193bd607ef979d32e80908bd7b367695663a099d1f5c77728b2"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.110/airband-0.9.110-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a7d4df9f2e497f7be0afd6a3f547de3bd8a1e9563215222fbbe5011d1648d1a"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.110/airband-0.9.110-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54b08dde8fc8981bce53aeb557295775da008f869611865351e5ec5beb79b80c"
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
