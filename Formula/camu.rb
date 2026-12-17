# Homebrew formula for camu (the camu-tui crate).
#
# Template: the release workflow (.github/workflows/release.yml) rewrites `version` and the three
# `sha256` lines (matched by their `# <target>` comments) for each tagged release, attaches the
# result to the GitHub release and, when HOMEBREW_TAP_TOKEN is set, pushes it to
# DeathSurfing/homebrew-tap so that `brew install DeathSurfing/tap/camu` works.
class Camu < Formula
  desc "Terminal UI for MyCamu: gate passes, leave/OD, timetable and attendance"
  homepage "https://github.com/DeathSurfing/Camu-TUI"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DeathSurfing/Camu-TUI/releases/download/v#{version}/camu-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0bca8ac10ea9ff19d007fb8319ce80319988498a12dd647b945f2a534aebc09a" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/DeathSurfing/Camu-TUI/releases/download/v#{version}/camu-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ad0029e5ca0d097e456bf65057c48df01feceb6804130624d30d6523b1382726" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DeathSurfing/Camu-TUI/releases/download/v#{version}/camu-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56c0315abdf134009c202d667741885aeb1dade72bf094684aefa60a883230ff" # x86_64-unknown-linux-gnu
    end
  end

  def install
    bin.install "camu"
    generate_completions_from_executable(bin/"camu", "completions")
  end

  test do
    assert_match "camu #{version}", shell_output("#{bin}/camu --version")
    assert_match "#compdef camu", shell_output("#{bin}/camu completions zsh")
    assert_match "complete -F _camu camu", shell_output("#{bin}/camu completions bash")
  end
end
