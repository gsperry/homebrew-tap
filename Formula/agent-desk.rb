# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.22"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.22/agent-desk_0.1.22_darwin_arm64.tar.gz"
      sha256 "95115d24b3619daf0c21e30aee15337f7eb8dab0bcb6784daee86f179ff16d6d"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.22/agent-desk_0.1.22_darwin_amd64.tar.gz"
      sha256 "c39c81f6d7e58548d61357781b2dad188d4a0b7992787938b175c60176d090e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.22/agent-desk_0.1.22_linux_arm64.tar.gz"
      sha256 "3813392ed7d01cc127d076aeb5b3bb16a9e16491a7a9e8cbe877f97cc031ddf1"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.22/agent-desk_0.1.22_linux_amd64.tar.gz"
      sha256 "84e076aab332cfd149104a85058e2c1ce5f61d1dc9e9d323999785861554f9e7"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
