class AgentAccess < Formula
  desc "Hosted cross-device authentication relay CLI for AI agents"
  homepage "https://agent-access.dev/"
  # Intel macOS loads this URL too, then stops at the arm64 requirement below.
  url "https://github.com/conn-castle/agent-access/releases/download/v0.4.0/agent-access_0.4.0_darwin_arm64.tar.gz"
  sha256 "639a9e4753387d704f5f10a167eaf27d351b1267a33f7268028b9b86dbcffb61"
  license :cannot_represent # PolyForm Perimeter 1.0.1

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.4.0/agent-access_0.4.0_linux_arm64.tar.gz"
      sha256 "e1faa5b232ed11b55cce3c1e1c62f2cac7d971dc3955228ae3c30d0c7c176969"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-access/releases/download/v0.4.0/agent-access_0.4.0_linux_amd64.tar.gz"
      sha256 "4cf2d1de9c9a0cf013c95a96726f41c3a18ec41603075b670a0dd1bbdaf3bb5c"
    end
  end

  def install
    bin.install "agent-access"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-access version").chomp
  end
end
