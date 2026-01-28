class Alwaysrunning < Formula
  desc "MCP server for keeping services alive and auto-restarting"
  homepage "https://github.com/hongkongkiwi/alwaysrunning"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_intel do
      url "https://github.com/hongkongkiwi/alwaysrunning/releases/download/v#{version}/alwaysrunning-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA"
    end

    on_arm do
      url "https://github.com/hongkongkiwi/alwaysrunning/releases/download/v#{version}/alwaysrunning-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA"
    end
  end

  on_linux do
    on_x86_64 do
      url "https://github.com/hongkongkiwi/alwaysrunning/releases/download/v#{version}/alwaysrunning-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA"
    end

    on_arm do
      url "https://github.com/hongkongkiwi/alwaysrunning/releases/download/v#{version}/alwaysrunning-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA"
    end
  end

  def install
    bin.install "alwaysrunning"
  end

  def caveats
    <<~EOS
      To use with Claude Desktop, add to your MCP config:
        {
          "mcpServers": {
            "alwaysrunning": {
              "command": "#{bin}/alwaysrunning",
              "args": ["serve"]
            }
          }
        }
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alwaysrunning --version").strip
  end
end
