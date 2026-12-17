class Runfoundry < Formula
  desc "Jenkins for the AI agent era — self-hosted YAML workflow runner for local AI CLIs"
  homepage "https://github.com/phankieuphu/RunFoundry"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_arm64.tar.gz"
      sha256 "198fcb81582d51575fce83b69b5c17092f3de690f729ec79dfa63edec7bfa211"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_amd64.tar.gz"
      sha256 "929aea3ad0b3f2bf66cce3214f42e2185522a27f8fff4812104e67407f7192ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_arm64.tar.gz"
      sha256 "9c9a1bb7e6a4b5d1468f4a6e03cde42ec4f68d7909e51d9a2539e9f983fae901"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_amd64.tar.gz"
      sha256 "150ea6b350032810dd685f103d3ca4c8f8a91f06a6024326ab855c06b87bff0f"
    end
  end

  def install
    bin.install "runfoundry"
  end

  def caveats
    <<~EOS
      RunFoundry stores runs and chats in PostgreSQL.

      Quick start (demo mode, no API keys needed):
        createdb runfoundry
        runfoundry
      Then open http://127.0.0.1:7340

      Run with your locally signed-in AI CLIs (Claude Code, Codex, Antigravity):
        runfoundry -check-providers
        runfoundry -live -full-access
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/runfoundry -h 2>&1")
  end
end
