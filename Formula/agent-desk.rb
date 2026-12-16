# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.20"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.20/agent-desk_0.1.20_darwin_arm64.tar.gz"
      sha256 "ff4ea011a80e308fa7ec4a5f4c071b1f71cbdad2bca7af45c4370abaa4e4cc24"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.20/agent-desk_0.1.20_darwin_amd64.tar.gz"
      sha256 "ddd77773f8b157a08aca7b1834b1245b0e5c424160bad1fff1cf993d91e29a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.20/agent-desk_0.1.20_linux_arm64.tar.gz"
      sha256 "e14d1fe594841fa21752fa190ab8cd46aae797a7610e5336e158c258380847d2"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.20/agent-desk_0.1.20_linux_amd64.tar.gz"
      sha256 "5c22357ffc439a093b8eb59dd3585f1ed99061b653f7574e960462de7aaaad18"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
