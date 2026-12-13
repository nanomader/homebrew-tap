class RepoHuddle < Formula
  desc "Ask coding agents about Git repositories in a shared web chat"
  homepage "https://github.com/nanomader/repo-huddle"
  url "https://github.com/nanomader/repo-huddle/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "235c416d4d1be266da78b371bf379dda9f938ca33d823b67171b0680ea6349ad"
  license "MIT"

  bottle do
    root_url "https://github.com/nanomader/repo-huddle/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "74a253c7627e6d50f4b6501949334349863a613b9ede5779111b8b529ebf6fdb"
  end

  depends_on "rust" => :build

  uses_from_macos "git"

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    # Keep the builder's Cargo cache path out of panic messages in bottles.
    ENV["CARGO_ENCODED_RUSTFLAGS"] = "--remap-path-prefix=#{ENV.fetch("CARGO_HOME")}=cargo"
    system "cargo", "install", "--no-track", *std_cargo_args
    doc.install "repo-huddle.example.toml", "THIRD_PARTY.md", Dir["web/vendor/*.LICENSE"]
  end

  def caveats
    <<~EOS
      Run repo-huddle and open http://127.0.0.1:7878.
      Sign in to an agent CLI or try repo-huddle --mock-agent and select Mock.
      There is no login. Anyone who can reach the server can run agents as your user.
    EOS
  end

  test do
    assert_equal "repo-huddle #{version}", shell_output("#{bin}/repo-huddle --version").strip
    port = free_port
    pid = spawn bin/"repo-huddle", "--mock-agent", "--bind", "127.0.0.1:#{port}", "--data-dir", testpath/"data"
    begin
      assert_match "<title>repo-huddle</title>",
                   shell_output("curl --silent --fail --retry 5 --retry-connrefused http://127.0.0.1:#{port}/")
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
