class Qurry < Formula
  desc "Free DataGrip alternative: terminal UI and MCP server for PostgreSQL, MySQL and Redis"
  homepage "https://github.com/Hkhyyy/qurry"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.6/qurry-cli_0.3.6_aarch64-apple-darwin.tar.gz"
      sha256 "72da8c0e2ed084cedf7282dee8391af4e9351daf17a2397b2f4b8156d061c912"
    end
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.6/qurry-cli_0.3.6_x86_64-apple-darwin.tar.gz"
      sha256 "4fb612016c3524866295827a702292057554b9b8fc5814ab4387678c31b4c327"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.6/qurry-cli_0.3.6_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3d166b020d4dd09211465b8ef8487a6f901bb921d8fe34bce241d8ef016d7f6"
    end
  end

  def install
    bin.install "qurry-tui", "qurry-mcp"
  end

  def caveats
    <<~EOS
      Register the MCP server with Claude Code (read-only by default):
        claude mcp add qurry -- #{opt_bin}/qurry-mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qurry-tui --version")
  end
end
