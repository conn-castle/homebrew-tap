class AgentAccess < Formula
  desc "Hosted cross-device authentication relay CLI for AI agents"
  homepage "https://agent-access.dev/"
  # Intel macOS loads this URL too, then stops at the arm64 requirement below.
  url "https://github.com/conn-castle/agent-access/releases/download/v0.3.0/agent-access_0.3.0_darwin_arm64.tar.gz"
  sha256 "8eb2d26db318271aad11068ac0a89cb7c72880f5b34679a752f10dfa8bce3494"
  license :cannot_represent # PolyForm Perimeter 1.0.1

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.3.0/agent-access_0.3.0_linux_arm64.tar.gz"
      sha256 "b528224acf96e1fff2aa2dd4568e2f73b9c4118da585ca775771be19d4db3bf5"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.3.0/agent-access_0.3.0_linux_amd64.tar.gz"
      sha256 "7681884c6529c408d59dbd03bb184c02ceb9edd2c38e153247309bf2d187d72e"
    end
  end

  def install
    bin.install "agent-access"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-access version").chomp
  end
end
