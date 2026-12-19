class AgentAccess < Formula
  desc "Hosted cross-device authentication relay CLI for AI agents"
  homepage "https://agent-access.dev/"
  # Intel macOS loads this URL too, then stops at the arm64 requirement below.
  url "https://github.com/conn-castle/agent-access/releases/download/v0.2.0/agent-access_0.2.0_darwin_arm64.tar.gz"
  sha256 "2315a6113ab9e8d67ab50651e5f350208f34437d4d0b7b059c06dbc16d2da80b"
  license :cannot_represent # PolyForm Perimeter 1.0.1

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.2.0/agent-access_0.2.0_linux_arm64.tar.gz"
      sha256 "0a082bf6b02ae34d6cdde09ea223f4cd8973fdab72240be1aacef2c05cba4a57"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.2.0/agent-access_0.2.0_linux_amd64.tar.gz"
      sha256 "d60c25389ab47f5a065eaaca28c5181ad766034a166a86e682c7b97c8a00ea6c"
    end
  end

  def install
    bin.install "agent-access"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-access version").chomp
  end
end
