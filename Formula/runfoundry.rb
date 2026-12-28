class Runfoundry < Formula
  desc "Jenkins for the AI agent era — self-hosted YAML workflow runner for local AI CLIs"
  homepage "https://github.com/phankieuphu/RunFoundry"
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_arm64.tar.gz"
      sha256 "282c7293ed66246ba79cf6e5bedc57306bc647c456e868ebc81b7ba16011d2c6"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_darwin_amd64.tar.gz"
      sha256 "edd4aba692883bc38192c24cc12abb71384b385a70815c0fb05082eff67771b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_arm64.tar.gz"
      sha256 "477be9afebf397cdd840dabece45f83275f01e5ac4ac70a857044a630762f9ed"
    end
    on_intel do
      url "https://github.com/phankieuphu/RunFoundry/releases/download/v#{version}/runfoundry_#{version}_linux_amd64.tar.gz"
      sha256 "6fc310cac563100372d9938a4415f69465c57d66826c8dc86aba38ae26bedfc3"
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
