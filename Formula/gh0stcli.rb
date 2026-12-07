class Gh0stcli < Formula
  desc "Client and MCP server for the gh0stcloud managed Kubernetes platform"
  homepage "https://gh0stservice.com/en/gh0stcloud/self-service"
  version "0.18.0"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.18.0/gh0stcli_0.18.0_darwin_arm64.tar.gz"
      sha256 "bc27931c725c584689732e5fadfd46646177bd036b411029e4fff27c89a0ad06"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.18.0/gh0stcli_0.18.0_darwin_amd64.tar.gz"
      sha256 "f648120faaa306924b4b52c999044fe506c2614900df3932a273417eba0e9e6a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.18.0/gh0stcli_0.18.0_linux_arm64.tar.gz"
      sha256 "a3325d591ffd5ac00c4cb9e574c93890241d3eaef99c753bfa754e249c4b3430"
    else
      url "https://nbg1.your-objectstorage.com/gh0stservice-updates-vb4/gh0stcli/releases/v0.18.0/gh0stcli_0.18.0_linux_amd64.tar.gz"
      sha256 "fd14689c4565232546c57612ca8a8724781e0ca76df4f22c81fb09af785e3aa0"
    end
  end

  def install
    bin.install "gh0stcli"
  end

  test do
    system bin/"gh0stcli", "--help"
  end
end
