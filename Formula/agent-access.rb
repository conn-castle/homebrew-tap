class AgentAccess < Formula
  desc "Hosted cross-device authentication relay CLI for AI agents"
  homepage "https://agent-access.dev/"
  # Intel macOS loads this URL too, then stops at the arm64 requirement below.
  url "https://github.com/conn-castle/agent-access/releases/download/v0.1.4/agent-access_0.1.4_darwin_arm64.tar.gz"
  sha256 "b5261418568fd8ac4c98d699caa28dc1ad164b9697ab23a7f65837011963c65d"
  license :cannot_represent # PolyForm Perimeter 1.0.1

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.1.4/agent-access_0.1.4_linux_arm64.tar.gz"
      sha256 "12831918cf75332f5d9207f8f7d8be3ad951f055f8dc227d491a0f59fb081b44"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.1.4/agent-access_0.1.4_linux_amd64.tar.gz"
      sha256 "dd280c45fe4448691d3595dcc8de80cb9d17f4dae64b416419cc330629b755d2"
    end
  end

  def install
    bin.install "agent-access"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-access version")
  end
end
