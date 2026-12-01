class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.17.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.17.0/gh0stcli_0.17.0_darwin_arm64.tar.gz"
      sha256 "ad2624522735e67374e3ce1bf995e892907d056b925b674d78be075089607460"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.17.0/gh0stcli_0.17.0_darwin_amd64.tar.gz"
      sha256 "12b3f1659b16d57a4e422d75c5235e280b975458f6b84e9c419c43ebc9c1584c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.17.0/gh0stcli_0.17.0_linux_arm64.tar.gz"
      sha256 "77620956953a4c7adeba0233aeaef019ac9c7aaca86a3818a3c30ef461da24ca"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.17.0/gh0stcli_0.17.0_linux_amd64.tar.gz"
      sha256 "832c8bddc35399b1bd2dcf86941bedd4d840d772ac3d5ee6063b9ff021497079"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
