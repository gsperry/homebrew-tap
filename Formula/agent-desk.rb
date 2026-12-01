# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.14"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.14/agent-desk_0.1.14_darwin_arm64.tar.gz"
      sha256 "ab01db52ac4e32ef302ea7220f28ef7440e45fc5b29a9eef0e39714104bd63b6"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.14/agent-desk_0.1.14_darwin_amd64.tar.gz"
      sha256 "758de77d7489c2ab60fb337f8a74f817dc29b00d7462c5b70dfd8736fbe980d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.14/agent-desk_0.1.14_linux_arm64.tar.gz"
      sha256 "b24f853d556bfbfe13475131a75df0985b9fe37d1606e11208fc146f0e63e786"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.14/agent-desk_0.1.14_linux_amd64.tar.gz"
      sha256 "f8f6199d5155afdb0f4e3b25e20f922c836f100c68457f40bf0f82698cfb1a99"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
