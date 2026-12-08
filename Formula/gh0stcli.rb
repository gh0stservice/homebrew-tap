class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.19.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.0/gh0stcli_0.19.0_darwin_arm64.tar.gz"
      sha256 "53f6630fa008b52848ae74ceff49d8cecc2a64beef2091255ea478244663c31d"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.0/gh0stcli_0.19.0_darwin_amd64.tar.gz"
      sha256 "26e13536299afc3dd3ccdf2ddd2b4b240e30fb5ca7e0e007470d22fb62fb1001"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.0/gh0stcli_0.19.0_linux_arm64.tar.gz"
      sha256 "abc21c3b37d121ac9c27652f58710e5e6f86a735a3257f5f18dcf822a963f244"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.19.0/gh0stcli_0.19.0_linux_amd64.tar.gz"
      sha256 "256e11540a47a0e37a909e016df227eba33db1dd7f3366e872ee3501f083e16a"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
