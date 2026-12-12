class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.3/al-darwin-arm64", using: :nounzip
      sha256 "dea10cd7a17fcd5e595daffd408c96364fb419b16afae43e64e4c6464851fe26"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.3/al-darwin-amd64", using: :nounzip
      sha256 "ff7150dbfcd6acdbf515da3e228e41f14ed00ee74ab829d4b7708adeec9660e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.3/al-linux-arm64", using: :nounzip
      sha256 "e35fb283a767d7dcf303dfa3048eea014fb04d421f3ce9e2ef89b6bdcf6f2ed3"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.3/al-linux-amd64", using: :nounzip
      sha256 "b55af4b4bf363341e0bbb73e85f4fb87fcab68d0761329b9075c2b5122542da0"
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
