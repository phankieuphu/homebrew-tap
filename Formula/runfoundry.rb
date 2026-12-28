class Runfoundry < Formula
  desc "Jenkins for the AI agent era — self-hosted YAML workflow runner for local AI CLIs"
  homepage "https://github.com/phankieuphu/RunFoundry"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_arm64.tar.gz"
      sha256 "2e6ad17c5515e25f489b8b19346fc2b910c165f98a5b82fb5404732d59dece8c"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_amd64.tar.gz"
      sha256 "61a07d69dd0843cb311d664e455baf2d55237058558396a07c5f9e4bbd5e55cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_arm64.tar.gz"
      sha256 "7083f34951008c58a7ab47350a1a4410fbb4921744146d1b159a0a19bf66c129"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_amd64.tar.gz"
      sha256 "63867d4b583de419a8a53b43616d7c284381824df4588be0d4069bfaf7fcd2f5"
    end
  end

  def install
    bin.install "runfoundry"
  end

  def caveats
    <<~EOS
      RunFoundry stores runs and chats in PostgreSQL.

      Quick start:
        createdb runfoundry
        runfoundry -check-providers
        runfoundry            # background service, live, FULL ACCESS
      Then open http://127.0.0.1:7340

      Full access lets AI CLIs edit files and run commands without a sandbox.
      Read-only:  runfoundry restart --no-full-access
      Demo mode:  runfoundry restart -live=false
      Manage it:  runfoundry status | logs | stop
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/runfoundry -h 2>&1")
  end
end
