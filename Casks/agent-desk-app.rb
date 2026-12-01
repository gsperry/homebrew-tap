# Homebrew cask for the Agent Desk macOS app. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS. The app must be signed
# and notarized before this goes into the tap.
cask "agent-desk-app" do
  version "0.1.14"
  sha256 "15034c79744f8282998cbd9ecf0a153722111f44a4d9270d3ff2fc3f5c42bb8c"

  url "https://github.com/gsperry/agent-desk/releases/download/v#{version}/Agent-Desk_#{version}_macos.zip"
  name "Agent Desk"
  desc "Desktop app for the coding agents agent-manager runs"
  homepage "https://agent-desk.app/"

  depends_on formula: "agent-manager"
  depends_on formula: "tmux"
  depends_on macos: :ventura

  app "Agent Desk.app"

  # Quit before an upgrade or uninstall; Homebrew reopens it after an
  # upgrade. The start-at-login item stays (upgrades run uninstall too, and
  # it names the same app); zap removes it.
  uninstall quit: "app.agent-desk.desktop"

  zap trash: [
    "~/Library/Application Support/agent-desk",
    "~/Library/Caches/app.agent-desk.desktop",
    "~/Library/LaunchAgents/Agent Desk.plist",
    "~/Library/Logs/Agent Desk",
    "~/Library/WebKit/app.agent-desk.desktop",
  ]
end
