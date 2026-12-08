# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.38"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.38"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "052dd83ab2b4a30f4176b30957c42e22f9d3376d1255d387a08e3212d1a9aae0"
    sha256 cellar: :any_skip_relocation, big_sur:       "54c47aee0a54d6af091ad5d88c60a34e404042226f1ee4c84a59f1498bdd1092"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "63bcd8b52cb635d5468cc75584bb36d87b914e4120c8f0ec4f035a869e5612bd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8a1e3b534c36607e5c63053dcc99eba90c3bf651321618f7958a1ba9cb755a19"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.38/airband-0.9.38-aarch64-apple-darwin.tar.gz"
      sha256 "333d1d60f4dae75339174269dbfd898583d8273a1fcd2e40a64c98192a0c0302"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.38/airband-0.9.38-x86_64-apple-darwin.tar.gz"
      sha256 "c05a4051d0212849296fad58c85a1b6681d3baf300ece306bb21491c63abef17"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.38/airband-0.9.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92a2e06d2b8db709de30032e92eeace0cecbade8927a46f8e0eaeb5822f04edd"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.38/airband-0.9.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6283aa086ad408f38137ddb45c661628e2c45b8d80cde94dd528163221d46b98"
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
