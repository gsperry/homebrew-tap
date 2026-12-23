# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.23"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.23/agent-desk_0.1.23_darwin_arm64.tar.gz"
      sha256 "c8bb02b493286bef21924f3023c4b76c012d2127f2489bce8a1df164a99920c3"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.23/agent-desk_0.1.23_darwin_amd64.tar.gz"
      sha256 "28842062ca86d5a4bbd23338ad5da4d89370bfd11322b6814cb3120e8c7fa4a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.23/agent-desk_0.1.23_linux_arm64.tar.gz"
      sha256 "67dc0b27cb616530a55dc021a806e94466549f6acd4129317f0fe805f11030dc"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.23/agent-desk_0.1.23_linux_amd64.tar.gz"
      sha256 "0265efc40c508ba37a6c2dd6bf37d2e7c58934f08a7bf9401a6bc7805fd77f09"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
