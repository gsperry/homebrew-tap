# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.21"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.21/agent-desk_0.1.21_darwin_arm64.tar.gz"
      sha256 "9a4f81e5803b4382284e3c5b788ca5c362d3162848949e32aefd9f4789180a63"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.21/agent-desk_0.1.21_darwin_amd64.tar.gz"
      sha256 "25d7e80314deca5673ccdbf6121b5a7f9a383e2d5997c3480a4940d63de1f50d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.21/agent-desk_0.1.21_linux_arm64.tar.gz"
      sha256 "7ea77c69833fa807309dcad54e341f41494514525dae5c283ccb188c0b22b190"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.21/agent-desk_0.1.21_linux_amd64.tar.gz"
      sha256 "a2e77757eb7ddde4575ad91da1b03980e1953d541232c6182b83983155626e75"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
