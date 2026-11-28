cask "agent-companion" do
  version "0.5.0"
  sha256 "01d15355b09c2623ab2c65d82a1fe056f0cd6b21c19d5f7318be73b7573cea52"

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
