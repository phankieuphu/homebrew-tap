class Runfoundry < Formula
  desc "Jenkins for the AI agent era — self-hosted YAML workflow runner for local AI CLIs"
  homepage "https://github.com/phankieuphu/RunFoundry"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_arm64.tar.gz"
      sha256 "8ac68c90feb0c89ae42ab501a0aaceb3ef050dd0f9b078ad04e39916f1626991"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_amd64.tar.gz"
      sha256 "f82b9d83551f300451a389d81ec117b95f67fca267c6bb601f26c4c2deb769cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_arm64.tar.gz"
      sha256 "c9667845bb6a810162c947b61b58f318dd7026516df1cde14d7a6386440293a2"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_amd64.tar.gz"
      sha256 "045406bc31383814df4a8347f709e860d350232cd7c5901789537e1b034cd6f0"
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
