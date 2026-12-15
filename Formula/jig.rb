class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_darwin_arm64.tar.gz"
      sha256 "c3f6b62b4212dc8e78aa974395619d0e577aaf81a076a85cf6b5936b7334469b"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_darwin_amd64.tar.gz"
      sha256 "0e7b557e95aa49d2a8b9152c2966cff621d07caa0cf5884b50671347138b44e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_linux_arm64.tar.gz"
      sha256 "2186f8ce6aba6827f148b2d9fb739064352b95e95552bdf8c3c3970ba5b625c5"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_linux_amd64.tar.gz"
      sha256 "39539337befd526e9dd13366cd33f5820b44f1b5fec328c297a7fbf3e0769bcf"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
