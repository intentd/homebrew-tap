class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.0/jig_darwin_arm64.tar.gz"
      sha256 "ae1586dbe0ea2d79b039aab9756c1591943379b89a215b4cae103ed09690be8c"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.0/jig_darwin_amd64.tar.gz"
      sha256 "5bc6243622c1fe737799c134b6659854ef1ed1aa3b82bc7e63f2f9c518efab17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.0/jig_linux_arm64.tar.gz"
      sha256 "f07f85f5a6b0638a7462c8d30a2b4ba0004803de1e9e5083f81eaf8f84c9226a"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.0/jig_linux_amd64.tar.gz"
      sha256 "9ef54bc4fc8c474e5b2cedd5ac2c57e872cd7f9e2f9d8e2908490e047a7ba87f"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
