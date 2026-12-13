cask "repo-sweep" do
  version "0.6.0"
  sha256 "0e1d621bf83827028734b4bd4692938a4fc7c94b790733fe13b9cbaecad67ede"

  url "https://github.com/nanomader/repo-sweep/releases/download/v#{version}/repo-sweep-#{version}.dmg"
  name "Repo Sweep"
  desc "Review Git repositories with Claude Code or Codex"
  homepage "https://github.com/nanomader/repo-sweep"

  depends_on macos: :ventura

  binary "Repo Sweep/repo-sweep"
end
