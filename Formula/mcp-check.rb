class McpCheck < Formula
  desc "Contract tests, token budgets and a traffic inspector for MCP servers"
  homepage "https://github.com/jdqniel/mcp-check"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jdqniel/mcp-check/releases/download/v0.1.0/mcp-check-v0.1.0-macos-arm64.tar.gz"
      sha256 "59f4b50702429d2e3a30b548a88785f2d17ebd8dfad0a7eeaafb8161a1cd23f9"
    end
    on_intel do
      url "https://github.com/jdqniel/mcp-check/releases/download/v0.1.0/mcp-check-v0.1.0-macos-x86_64.tar.gz"
      sha256 "2f5c282e0484b03701290e8745b04dac5bbc95f2bd44295231e60b968f58fffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdqniel/mcp-check/releases/download/v0.1.0/mcp-check-v0.1.0-linux-arm64.tar.gz"
      sha256 "e43664856bd8f082be956da7529ab6ebc6102c76c7c79fdf4b8acfa809e07dc3"
    end
    on_intel do
      url "https://github.com/jdqniel/mcp-check/releases/download/v0.1.0/mcp-check-v0.1.0-linux-x86_64.tar.gz"
      sha256 "6fe39ba9b29303ad40b9aca166ffc79de87f97f942db44cd6ac86a1b6bccadef"
    end
  end

  def install
    bin.install "mcp-check"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/mcp-check --version")
  end
end
