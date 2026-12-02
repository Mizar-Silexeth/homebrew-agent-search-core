class AgentSearchCore < Formula
  desc "Local-first evidence search and grounded answers for AI agents"
  homepage "https://github.com/Mizar-Silexeth/agent-search-core"
  url "https://github.com/Mizar-Silexeth/agent-search-core/releases/download/v0.3.4/agent-search-core-0.3.4.tgz"
  sha256 "5e601bf9a843f49f3de4dee820ec8a7bcb68cdf9c8ec0d6b405c2cff5639dfc7"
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
