class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_darwin_arm64.tar.gz"
      sha256 "5e06bda8614aa8948979b0afdee00731c07d25ce737b8b480d689c31a9cea11f"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_darwin_amd64.tar.gz"
      sha256 "c90b5399096361a716536937a82cb626986e611cb566700b436875914b297bbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_linux_arm64.tar.gz"
      sha256 "3292a8491a682cfb79cef06d605e603ec2d6477842f1d636233a7d261667b19a"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_linux_amd64.tar.gz"
      sha256 "c8f4bb60fafb5247c0f439e015e41136eee9dd442330e9e382242d89a55b4c40"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
