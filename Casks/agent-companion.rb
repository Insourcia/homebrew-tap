cask "agent-companion" do
  version "0.5.2"
  sha256 "85a1c1610a0e5c6b569b6827281f7eca39185b2818563e865f4546d482b1732f"

  url "https://github.com/Insourcia/agent-companion-releases/releases/download/v#{version}/Agent-Companion-#{version}.zip"
  name "Agent Companion"
  desc "Menu bar companion for Claude Code sessions"
  homepage "https://github.com/Insourcia/agent-companion-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Agent Companion.app"
  binary "#{appdir}/Agent Companion.app/Contents/Helpers/agco"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Agent Companion.app"],
        writable_paths: ["{{appdir}}/Agent Companion.app"]
  end

  uninstall launchctl: "app.agentcompanion.daemon",
            quit:      "app.agentcompanion"

  zap trash: [
    "~/Library/Application Support/AgentCompanion",
    "~/Library/Preferences/app.agentcompanion.plist",
  ]
end
