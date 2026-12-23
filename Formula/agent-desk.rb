# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.24"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.24/agent-desk_0.1.24_darwin_arm64.tar.gz"
      sha256 "759be18efa77c643e00922c7492ea845e78f57e19ed426814176cb5616ffe75c"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.24/agent-desk_0.1.24_darwin_amd64.tar.gz"
      sha256 "b224bac06fcd5a64bf32e1df5bdb9d86121ab488b9c97c0db7023f83a65e449a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.24/agent-desk_0.1.24_linux_arm64.tar.gz"
      sha256 "668f665b99393aa3d99556120abbdf167eb960a0dfa19e2094b5ae6769d3105e"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.24/agent-desk_0.1.24_linux_amd64.tar.gz"
      sha256 "a9a443c178b0352b3e89ef5af466285d2ca57fc4c2eb5e7ea0792cca9c0e61e4"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
