class ReadBeforeInstall < Formula
  desc "Skill that makes coding agents review other skills before installing them"
  homepage "https://github.com/nanomader/read-before-install"
  url "https://github.com/nanomader/read-before-install/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "f524fc7f88a274bbc02a0d1a0d0b99a290aa6ea2e243f7aff46ef7aaef828d49"
  license "MIT"

  def install
    pkgshare.install "skills/read-before-install/SKILL.md"
  end

  def caveats
    <<~EOS
      Link the skill once for each agent you use.
        Claude Code:
          mkdir -p ~/.claude/skills && ln -s #{opt_pkgshare} ~/.claude/skills/
        Codex:
          mkdir -p ~/.agents/skills && ln -s #{opt_pkgshare} ~/.agents/skills/
          Codex also needs one line in ~/.codex/AGENTS.md, or it may install too early:
          https://github.com/nanomader/read-before-install#install
      Before you uninstall, remove those links.
    EOS
  end

  test do
    assert_match "name: read-before-install", (pkgshare/"SKILL.md").read
  end
end
