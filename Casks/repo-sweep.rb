cask "repo-sweep" do
  version "0.7.0"
  sha256 "aeb400bf6f01606e550eddfff6a1b5e8e2fe11579b2516cb65ae16646e3d6bd9"

  url "https://github.com/nanomader/repo-sweep/releases/download/v#{version}/repo-sweep-#{version}.dmg"
  name "Repo Sweep"
  desc "Review Git repositories with Claude Code or Codex"
  homepage "https://github.com/nanomader/repo-sweep"

  depends_on macos: :ventura

  binary "Repo Sweep/repo-sweep"
end
