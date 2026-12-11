class MatlabMcpServer < Formula
  desc "Official MathWorks MCP server for MATLAB"
  homepage "https://github.com/matlab/matlab-mcp-server"
  url "https://github.com/matlab/matlab-mcp-server/releases/download/v0.17.0/matlab-mcp-server-macos-arm64"
  version "0.17.0"
  sha256 "e7c57baf58f2371137cc6ab88a2c0a5ce4f44ab159ad298345bfce73a2210b20"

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
