cask "superagent" do
  version "2.1.33"
  sha256 "1c37869158e89cb9f39d1ee058c49ff7d1e9105068989a6903f15cefd48ce6f0"

  url "https://github.com/pungme/superagent-desktop/releases/download/v#{version}/SuperAgent.dmg",
      verified: "github.com/pungme/superagent-desktop/"
  name "Superagent"
  desc "Desktop home for Claude Code, Codex and Antigravity coding agents"
  homepage "https://superagent.computer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "SuperAgent.app"

  zap trash: [
    "~/Library/Application Support/SuperAgent",
    "~/Library/Preferences/dev.superagent.app.plist",
    "~/Library/Saved Application State/dev.superagent.app.savedState",
  ]
end
