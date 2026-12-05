class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.0/al-darwin-arm64", using: :nounzip
      sha256 "81fa466cf5bada160bb5260deeaa22949308ed727812592d8457d7fe96a194b5"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.0/al-darwin-amd64", using: :nounzip
      sha256 "b5ed54a0544e8159e8550c42ca992871c85b9e5eabda283842d287daa52af07d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.0/al-linux-arm64", using: :nounzip
      sha256 "800a9be40006371a4c60c817855259f73a6dc05f753925106f2bea32d197b24c"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.0/al-linux-amd64", using: :nounzip
      sha256 "ecfe2f693e2de988bfa32249fdd56bbcae4f272cb83c60929b727ee1feb9a68f"
    end
  end

  def install
    bin.install Dir["al-*"].first => "al"
    chmod 0555, bin/"al" # generate_completions_from_executable fails otherwise
    generate_completions_from_executable(bin/"al", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/al --version")
  end
end
