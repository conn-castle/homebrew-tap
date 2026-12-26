class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.0/al-darwin-arm64", using: :nounzip
      sha256 "136a203fd1201ddb9568b2bd80635e591d24cf4b7fa4ad465596c51dea32e74c"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.0/al-darwin-amd64", using: :nounzip
      sha256 "b2536eccc7d57dd455edb991839aa07fd20a819261bc6383789d42fcfd640fcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.0/al-linux-arm64", using: :nounzip
      sha256 "e1d3356fa8cd1e12769a796ac83fd1b847cce71379e696fd440e3ddb758819a4"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.0/al-linux-amd64", using: :nounzip
      sha256 "d8d81446fa01670444e1153d59709082f5a19f7a446a400cde37c845ba6df999"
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
