class AgentSearchCore < Formula
  desc "Local-first evidence search and grounded answers for AI agents"
  homepage "https://github.com/Mizar-Silexeth/agent-search-core"
  url "https://github.com/Mizar-Silexeth/agent-search-core/releases/download/v0.3.2/agent-search-core-0.3.2.tgz"
  sha256 "e0f67109cedf08a2b7c15d6e079a0c9d1c52ec118dde2457116526d7078ea42b"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"dist/src/cli.js" => "agent-search"
  end

  test do
    assert_match "agent-search", shell_output("#{bin}/agent-search --help")
  end
end
