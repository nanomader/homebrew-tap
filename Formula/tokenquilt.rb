class Tokenquilt < Formula
  desc "Publish ChatGPT and Claude Code activity on a GitHub profile"
  homepage "https://github.com/nanomader/tokenquilt"
  url "https://github.com/nanomader/tokenquilt/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "2d8a7ae0ba49674d4cfb33a9c8971af0dd45ee4864a9937647f435b86a7b49e4"
  license "MIT"

  depends_on "gh"
  depends_on "python@3.15"

  def install
    python = formula_opt_bin("python@3.15")/"python3.15"
    bin.mkpath
    system python, "-B", "tools/build.py", bin/"tokenquilt", "--interpreter", "#{python} -I"
    doc.install "AGENTS.md"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tokenquilt --version").strip
    assert_equal false, JSON.parse(shell_output("#{bin}/tokenquilt status --json")).fetch("configured")
    message = { id: "example", usage: { input_tokens: 42, output_tokens: 7 } }
    row = { type: "assistant", timestamp: Time.now.utc.strftime("%FT%TZ"), message: message }
    (testpath/".claude/projects/demo.jsonl").write JSON.generate(row)
    result = shell_output("#{bin}/tokenquilt preview --source claude --days 90 -o demo.svg --json")
    assert_equal "claude", JSON.parse(result).fetch("source")
    assert_match "Claude Code token activity", (testpath/"demo.svg").read
  end
end
