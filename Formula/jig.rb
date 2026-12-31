class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_darwin_arm64.tar.gz"
      sha256 "4df8c8a6aa0ee7a8a57d1ccbccc40511256071c2bddc264d7125e058bc3872ab"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_darwin_amd64.tar.gz"
      sha256 "adfbc9a1a5780ef8da025908a2887fa817220a2a9a5767afe522cb14fd8249f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_linux_arm64.tar.gz"
      sha256 "6867baaf228c97b00d08beeff51f6847fe189cf982d7eb077abbb96621926fee"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_linux_amd64.tar.gz"
      sha256 "277d27e55d98022a2559b0e5490189c99ee9975734ae299c7392d54002283c08"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
