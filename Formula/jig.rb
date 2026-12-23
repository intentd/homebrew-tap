class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_darwin_arm64.tar.gz"
      sha256 "519c852c1a9b92f0b6f09ed6071056a940ca2ccde835b2b13df3699539e72b1d"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_darwin_amd64.tar.gz"
      sha256 "1b03257ef4def84e2c5b7d1bec00bfb55b9ee80016ad1b4fba794d4c9b6faa88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_linux_arm64.tar.gz"
      sha256 "ba5a7e851ca853222ff5634c0f82ad656dac66a937c50d1ba1df4f44e535a7c2"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.2/jig_linux_amd64.tar.gz"
      sha256 "2f5c4a1bb8546ee2c49696afcb837b83904d4d3925138f77cefc6c660acba61b"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
