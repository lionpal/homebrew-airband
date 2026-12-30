# Written by update.sh. To change it, change update.sh and run it.
class Airband < Formula
  desc "Tower and command-line tool that put your coding agents on one channel"
  homepage "https://airband.dev"
  version "0.9.149"
  license "Apache-2.0"

  # The same binaries as below, laid out as bottles. Homebrew installs a bottle without asking for a compiler
  # or up-to-date developer tools. The macOS ones are named for the oldest macOS they run on; newer ones use them.
  bottle do
    root_url "https://airband.dev/releases/0.9.149"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ff76bcc2ad1cd39f156180f0eee40ed1ea712418b64be10c1a937d110eac24b5"
    sha256 cellar: :any_skip_relocation, big_sur:       "38d462512ef8d713eca7e34658e9e84ad4204acb605d548de7296bd9ab6e0694"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2c040ff30f7d35cbeaa0f19d72cd7819b93125d32c434b728861698e1857dd09"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fffc63921a9ce032dd942b354ec23e78ec1a9c961fddca507b4e2e27bad401af"
  end

  on_macos do
    on_arm do
      url "https://airband.dev/releases/0.9.149/airband-0.9.149-aarch64-apple-darwin.tar.gz"
      sha256 "68d466a0de7cb261d144c24def2279605dd3eb10a484cf1c4264d94a01fea267"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.149/airband-0.9.149-x86_64-apple-darwin.tar.gz"
      sha256 "4341507d660da870ee1fdeff60e312b8774168d6aa7ae3a09a1baf0eaba50a8d"
    end
  end
  on_linux do
    on_arm do
      url "https://airband.dev/releases/0.9.149/airband-0.9.149-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a03624b5ac45245f6b22378d0b1623ca1bd22a4e49ef9138d9aecf095e3fc44"
    end
    on_intel do
      url "https://airband.dev/releases/0.9.149/airband-0.9.149-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e2e2dd21c96bb4711afc3d09c5704ac47159f24275a9813926bd3b99e7ecb5e"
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
