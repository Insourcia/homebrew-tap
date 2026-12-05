cask "agent-companion" do
  version "0.5.15"
  sha256 "d1139c679c6d43f9585b9bc458f0c4a697fd1372321a5d4e2857556d18fa07f8"

  url "https://github.com/Insourcia/agent-companion/releases/download/v#{version}/Agent-Companion-#{version}.zip"
  name "Agent Companion"
  desc "Menu bar companion for Claude Code sessions"
  homepage "https://github.com/Insourcia/agent-companion"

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
