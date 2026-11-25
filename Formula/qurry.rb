class Qurry < Formula
  desc "Free DataGrip alternative: terminal UI and MCP server for PostgreSQL, MySQL and Redis"
  homepage "https://github.com/Hkhyyy/qurry"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.5/qurry-cli_0.3.5_aarch64-apple-darwin.tar.gz"
      sha256 "ef8afa8608f1368bae8b988bc4eea2c739efeb9b2dfadb804bb1ff1f107294a1"
    end
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.5/qurry-cli_0.3.5_x86_64-apple-darwin.tar.gz"
      sha256 "188a9faf115c4b25f572f4d4341a1fe44e7bc0bbd8243b75924298770f10e5a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.5/qurry-cli_0.3.5_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c18d89429123fc273b349052c11a25a6543c00feb4d3a88c0698d576a37db6c0"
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
