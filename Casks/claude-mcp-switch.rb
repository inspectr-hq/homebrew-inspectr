cask "claude-mcp-switch" do
  version "1.2.0"
  sha256 "7ad5dfa3a5b760ac690cd18d24ca6db8f424beb47de249fe35663be3da6cb3f1"

  url "https://github.com/inspectr-hq/claude-mcp-switch/releases/download/v1.2.0/ClaudeMcpSwitch-1.2.0.dmg"
  name "Claude MCP Switch"
  desc "macOS menu bar app for managing Claude Desktop MCP servers"
  homepage "https://github.com/inspectr-hq/claude-mcp-switch"

  app "Claude MCP Switch.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: [
    "~/Library/Application Support/com.inspectr.ClaudeMcpSwitch",
    "~/Library/Preferences/com.inspectr.ClaudeMcpSwitch.plist",
    "~/Library/Saved Application State/com.inspectr.ClaudeMcpSwitch.savedState",
  ]
end
