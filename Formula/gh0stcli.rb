class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.20.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.20.0/gh0stcli_0.20.0_darwin_arm64.tar.gz"
      sha256 "be5a81651f59501363a13aa3ec8b038d6f5d7ed5a8cabb1a786e43a9b771fafc"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.20.0/gh0stcli_0.20.0_darwin_amd64.tar.gz"
      sha256 "bead41c798fb2ad86b28a3f522203c4279d233f71acd60d592305be45779ced2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.20.0/gh0stcli_0.20.0_linux_arm64.tar.gz"
      sha256 "2c8865adc48c7b0eeb10b3e2fffc64fd7117a7bf1b36862006824ffcbe871397"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.20.0/gh0stcli_0.20.0_linux_amd64.tar.gz"
      sha256 "de82e4443e30a88c2140e884ebc288ebb49c90052bd7c0d34847b70e07d57d1c"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
