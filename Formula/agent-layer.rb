class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.4/al-darwin-arm64", using: :nounzip
      sha256 "efa3129511d3bbbc11f6f567c4aa71d832bfdb44afedbbf2be37baa4b68eccc8"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.4/al-darwin-amd64", using: :nounzip
      sha256 "7e276d2f368a3f7ec41fed05f474674d6b52488ac4a6a5062c47ecca5cf5a6d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.4/al-linux-arm64", using: :nounzip
      sha256 "9701bc0dc1ba3e92482699331eae4bf0baada3d798b15758254823cf2323d671"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.4/al-linux-amd64", using: :nounzip
      sha256 "19fb55b4f965ce62cfae2960365d7f78bb3a2a767983309d1510761045c5e38b"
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
