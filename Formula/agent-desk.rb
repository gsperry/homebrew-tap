# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.16"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.16/agent-desk_0.1.16_darwin_arm64.tar.gz"
      sha256 "d8bb80ad86e1925e54676c6b5905adb92abea12a984328f7a702a6d8bb9c9aec"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.16/agent-desk_0.1.16_darwin_amd64.tar.gz"
      sha256 "e196fced05de4f8ad576cb217cd02eb6ebbf07815f831a55bcd750b84491513e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.16/agent-desk_0.1.16_linux_arm64.tar.gz"
      sha256 "7a3a312c8dabdda8729d0bb850d31615095a388d6843bb2bec41bc4c50e3a48a"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.16/agent-desk_0.1.16_linux_amd64.tar.gz"
      sha256 "7154c668b8d490c4ef75b799c7956ca1a45780a8fff06ed14f220097fe64da9d"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
