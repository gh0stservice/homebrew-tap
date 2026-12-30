class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.22.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.22.0/gh0stcli_0.22.0_darwin_arm64.tar.gz"
      sha256 "0245a479cd4aea67897a8a6c217b27db37140ec804482e3214e644f56acd6703"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.22.0/gh0stcli_0.22.0_darwin_amd64.tar.gz"
      sha256 "ff407574cf6521ac30fbdcf9586af2cc3111f2706726e50f95eb0f3e8d23f18c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.22.0/gh0stcli_0.22.0_linux_arm64.tar.gz"
      sha256 "f7194f8649290425caee4c4e41039dcd85a58b018d1a95abcae1bc6c8ddd27a3"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.22.0/gh0stcli_0.22.0_linux_amd64.tar.gz"
      sha256 "511a0dedc0f3f9ef35854f7bd8229616ccb9b5c551e6923643b0efbe8df9bb51"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
