cask "agent-companion" do
  version "0.5.54"
  sha256 "b9ab8dff6e6e5e73cd35e69cf732a8fa0005600ccb6669f5a54124d408f8eb2c"

  url "https://github.com/Insourcia/agent-companion/releases/download/v#{version}/Agent-Companion-#{version}.zip"
  name "Agent Companion"
  desc "Companion app for running many Claude Code sessions across several accounts"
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
