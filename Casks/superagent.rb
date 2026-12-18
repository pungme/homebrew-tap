cask "superagent" do
  version "2.1.31"
  sha256 "dfa1a39988bac70adcb814f64d411b8ecdf2cbdb3b1078d69a554b08ed3cffa0"

  url "https://github.com/pungme/superagent-desktop/releases/download/v#{version}/SuperAgent.dmg",
      verified: "github.com/pungme/superagent-desktop/"
  name "Superagent"
  desc "Desktop app for Claude Code, Codex and Antigravity with a real browser and iOS Simulator"
  homepage "https://superagent.computer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "SuperAgent.app"

  zap trash: [
    "~/Library/Application Support/SuperAgent",
    "~/Library/Preferences/dev.superagent.app.plist",
    "~/Library/Saved Application State/dev.superagent.app.savedState",
  ]
end
