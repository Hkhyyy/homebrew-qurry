class Qurry < Formula
  desc "Free DataGrip alternative: terminal UI and MCP server for PostgreSQL, MySQL and Redis"
  homepage "https://github.com/Hkhyyy/qurry"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.4/qurry-cli_0.3.4_aarch64-apple-darwin.tar.gz"
      sha256 "f11aa5f666182e37eff367f3b34b049a4eb199297b3e833ecf88ffdfd42596d5"
    end
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.4/qurry-cli_0.3.4_x86_64-apple-darwin.tar.gz"
      sha256 "86d6cb75236f5dbf8d9a6b7db84c70b5534f2f55fe0265a1468ed4c0611391e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Hkhyyy/qurry/releases/download/v0.3.4/qurry-cli_0.3.4_x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06965cfcc2af6c4f956d486e5607977b7870f9c7f55e2df8eab1e4b8d142c992"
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
