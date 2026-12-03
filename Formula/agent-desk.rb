# Homebrew formula for the agent-desk command. Rendered by
# scripts/homebrew.sh from a release's SHA256SUMS; do not edit the copy in
# the tap by hand.
class AgentDesk < Formula
  desc "Local GUI for the coding agents agent-manager runs"
  homepage "https://agent-desk.app"
  version "0.1.15"
  license "Apache-2.0"

  depends_on "agent-manager"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.15/agent-desk_0.1.15_darwin_arm64.tar.gz"
      sha256 "53f003b01405c353a39109121e1025303b811a1aa23766d0bd89cc6d2b82330f"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.15/agent-desk_0.1.15_darwin_amd64.tar.gz"
      sha256 "396c9a638cabf4df71bb538a412db82997a25f9d17d275cbb76c842b6e744b79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.15/agent-desk_0.1.15_linux_arm64.tar.gz"
      sha256 "50d0b2fb9938f91a2b09738acaebb9ad667e95a88fad3be0b2677e463d11bc0f"
    end
    on_intel do
      url "https://github.com/gsperry/agent-desk/releases/download/v0.1.15/agent-desk_0.1.15_linux_amd64.tar.gz"
      sha256 "4e8c47c0cd658030ed1e9f6c42dba0e3cf9f14751aaca7af33bd5e96714a2dc1"
    end
  end

  def install
    bin.install "agent-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-desk --version")
  end
end
