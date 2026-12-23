class MatlabMcpServer < Formula
  desc "Official MathWorks MCP server for MATLAB"
  homepage "https://github.com/matlab/matlab-mcp-server"
  url "https://github.com/matlab/matlab-mcp-server/releases/download/v0.18.0/matlab-mcp-server-macos-arm64"
  version "0.18.0"
  sha256 "d5d7d660f1e4bcdb8bf7af47ea61cf1c2338ce7d7b98ecfa6ad62428f40d7931"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "matlab-mcp-server-macos-arm64" => "matlab-mcp-server"
    chmod 0755, bin/"matlab-mcp-server"
  end

  test do
    assert_match " v#{version}", shell_output("#{bin}/matlab-mcp-server --version")
  end
end
