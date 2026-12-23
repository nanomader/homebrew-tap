class ReadBeforeInstall < Formula
  desc "Skill that makes coding agents review other skills before installing them"
  homepage "https://github.com/nanomader/read-before-install"
  url "https://github.com/nanomader/read-before-install/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b6a2d85ee694d8999b5726401622900463c7922c7a5812fafec94f16f1740101"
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
      Before you uninstall, remove those links.
    EOS
  end

  test do
    assert_match "name: read-before-install", (pkgshare/"SKILL.md").read
  end
end
