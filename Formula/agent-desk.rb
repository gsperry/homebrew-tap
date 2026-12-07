# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.17"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.17/agent-desk_0.1.17_darwin_arm64.tar.gz"
      sha256 "33730076a1e1db4214e174ca68b665397f08a49f8222051f10d40402ab6fc22b"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.17/agent-desk_0.1.17_darwin_amd64.tar.gz"
      sha256 "e9d7fe76619c37c9bffd447b2a391d67b15babccf2b262e09ed9bc283d4ac09a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.17/agent-desk_0.1.17_linux_arm64.tar.gz"
      sha256 "27f77572fb61e6f65c91c70b42e73021fa9944777594def2ece0d1c649861533"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.17/agent-desk_0.1.17_linux_amd64.tar.gz"
      sha256 "3dedc3fd784ffb5d970faf3a00e9c4ae5a9fd5c0fd1fdcd5d089f0a1981bf996"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
