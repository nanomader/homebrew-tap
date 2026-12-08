class NightShiftCoordinator < Formula
  desc "Run prepared Codex tasks in separate Git worktrees"
  homepage "https://github.com/nanomader/night-shift-coordinator"
  url "https://github.com/nanomader/night-shift-coordinator/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ac27fb2a09b68a444dbf109527873c64d6f449b30a0f5d9fd4d87772bfc103cd"
  license "Apache-2.0"

  depends_on "rust" => :build

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      To run tasks, configure Git and Codex CLI with App Server support.
      The default worker also needs GitHub access for pull requests, review and merge.
    EOS
  end

  test do
    assert_equal "nsc #{version}", shell_output("#{bin}/nsc --version").strip
    assert_match "Supervise prepared Night Shift slice execution", shell_output("#{bin}/nsc --help")
    system "git", "init", "--quiet"
    assert_match "path is not a directory", shell_output("#{bin}/nsc run missing 2>&1", 1)
  end
end
