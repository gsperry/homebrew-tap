# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.18"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.18/agent-desk_0.1.18_darwin_arm64.tar.gz"
      sha256 "9dc65f85990231755cd1e8e6977686981d2c0bf298176d9674964203876e3e47"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.18/agent-desk_0.1.18_darwin_amd64.tar.gz"
      sha256 "8c43b08c24e4b6e5e04a92ccd83647d6b5d6c4c8c250c66bce8d45754056b40d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.18/agent-desk_0.1.18_linux_arm64.tar.gz"
      sha256 "d48550730177766faa120211cd8b86b3b3a54b05d85d75e8496a73c603f120a1"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.18/agent-desk_0.1.18_linux_amd64.tar.gz"
      sha256 "3d1b4e3511bb9a849b8112674d74e93489232714ba023c2486a9d86051037e53"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
