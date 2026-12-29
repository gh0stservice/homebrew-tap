class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.21.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.21.0/gh0stcli_0.21.0_darwin_arm64.tar.gz"
      sha256 "5ab877bb77fe27546b052ab09dbcb77ee5225c968bc7aae74095a40700ecec09"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.21.0/gh0stcli_0.21.0_darwin_amd64.tar.gz"
      sha256 "4562c075d3f5049a2f6514eb4e2b053590473ec90f9b8c455d6ee9e86f76fae1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.21.0/gh0stcli_0.21.0_linux_arm64.tar.gz"
      sha256 "bee046a63c6379f01d7cfba9a4b40f02f90f022477247c97f033fc00251cf0f9"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.21.0/gh0stcli_0.21.0_linux_amd64.tar.gz"
      sha256 "be9beef9e7ad23e455d1d28ad5a0a19799f436c25b78df72ea32c52eb37b09fa"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
