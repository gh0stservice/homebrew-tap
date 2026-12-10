class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.19.1"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.1/gh0stcli_0.19.1_darwin_arm64.tar.gz"
      sha256 "4ede37258bc0fc935665c2da1552da408a7fe7d34f8a5dfed1e6ae0be21d60ac"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.1/gh0stcli_0.19.1_darwin_amd64.tar.gz"
      sha256 "0294e1884b8b689c10739214dc8d2d072f965e50c7902fbfab96e114915f8885"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.1/gh0stcli_0.19.1_linux_arm64.tar.gz"
      sha256 "b84e7d2616f0d03ca7d5a2b2bb292cc623ecf7389b5a359a275fc5f118e54955"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.1/gh0stcli_0.19.1_linux_amd64.tar.gz"
      sha256 "5f8ebe0fefe0ab7bef31b4ebb26796dd513447484bce80eddc7247874ad604d2"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
